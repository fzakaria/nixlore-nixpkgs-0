From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-alertmanager: redact bot token from failed Telegram sends
Date: Wed, 04 Nov 2026 12:54:24 +0000
Message-ID: <583180.patch.31e63c8ea12d@nixpkgs.nixlore.dev>
In-Reply-To: <583180@nixpkgs.nixlore.dev>
References: <583180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583180/commits/31e63c8ea12db0eb111429a4e65b9f8f2f36ba66
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A failed Telegram send returned Go's *url.Error unchanged, whose URL carries
the bot token in its path, so the token ended up in the logs. Backport
prometheus/alertmanager#5254, which applies notify.RedactURL to that error,
adapted to v0.33.1. Run the regression test in postCheck because subPackages
limits checkPhase to cmd/.

Assisted-by: omp (openai-codex/gpt-6.1-sol)
---
 .../pr/prometheus-alertmanager/package.nix    | 21 ++++++++++
 .../telegram-redact-send-url-test.patch       | 41 +++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-alertmanager/telegram-redact-send-url-test.patch

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index 4116c98b671c..63ae0d0de2c9 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   callPackage,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   nixosTests,
   versionCheckHook,
@@ -29,6 +30,18 @@ buildGoModule (finalAttrs: {
     hash = "sha256-LGjBuZ7kbtABunEk2YyCKILsPS/0FlS/6Mf/2qVpseI=";
   };
 
+  patches = [
+    # https://github.com/prometheus/alertmanager/pull/5254
+    (fetchpatch {
+      url = "https://github.com/prometheus/alertmanager/commit/bccb5e5e9b97f7170712305691d2b6d652c97f83.patch";
+      includes = [ "notify/telegram/telegram.go" ];
+      # The released source predates this error-classification helper.
+      decode = "sed -e 's/wrapWithFailureReason(err)/err/g' -e 's/wrapWithFailureReason(notify.RedactURL(err))/notify.RedactURL(err)/g'";
+      hash = "sha256-DGbNdTOLyJOprzgf0DMv36cEVbnebWPWCTMcV7oRfsY=";
+    })
+    ./telegram-redact-send-url-test.patch
+  ];
+
   postPatch = ''
     cp -r ${elmUi}/. ui/app/dist
   '';
@@ -39,6 +52,14 @@ buildGoModule (finalAttrs: {
     "cmd/amtool"
   ];
 
+  # subPackages limits checkPhase to cmd/, so run the backported regression test explicitly.
+  postCheck = ''
+    go test ./notify/telegram/ -run '^TestTelegramNotifyRedactsSendURL$'
+  '';
+
+  # The regression test binds an httptest server on loopback.
+  __darwinAllowLocalNetworking = true;
+
   ldflags =
     let
       t = "github.com/prometheus/common/version";
diff --git a/pkgs/by-name/pr/prometheus-alertmanager/telegram-redact-send-url-test.patch b/pkgs/by-name/pr/prometheus-alertmanager/telegram-redact-send-url-test.patch
new file mode 100644
index 000000000000..ead20f455386
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-alertmanager/telegram-redact-send-url-test.patch
@@ -0,0 +1,41 @@
+Regression for https://github.com/prometheus/alertmanager/pull/5254,
+adapted to the released config.TelegramConfig type and test layout.
+
+diff --git a/notify/telegram/telegram_test.go b/notify/telegram/telegram_test.go
+index 7192d49..8d5c26a 100644
+--- a/notify/telegram/telegram_test.go
++++ b/notify/telegram/telegram_test.go
+@@ -213,3 +213,33 @@ func TestTelegramNotify(t *testing.T) {
+ 		})
+ 	}
+ }
++
++func TestTelegramNotifyRedactsSendURL(t *testing.T) {
++	token := "secret-bot-token"
++	srv := httptest.NewServer(http.HandlerFunc(func(http.ResponseWriter, *http.Request) {}))
++	u, err := url.Parse(srv.URL)
++	require.NoError(t, err)
++	srv.Close()
++
++	notifier, err := New(
++		&config.TelegramConfig{
++			Message:    "test",
++			HTTPConfig: &commoncfg.HTTPClientConfig{},
++			APIUrl:     &amcommoncfg.URL{URL: u},
++			BotToken:   commoncfg.Secret(token),
++		},
++		test.CreateTmpl(t),
++		promslog.NewNopLogger(),
++	)
++	require.NoError(t, err)
++
++	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
++	defer cancel()
++	ctx = notify.WithGroupKey(ctx, "1")
++
++	retry, err := notifier.Notify(ctx, &types.Alert{Alert: model.Alert{Labels: model.LabelSet{"alertname": "test"}}})
++	require.True(t, retry)
++	require.Error(t, err)
++	require.NotContains(t, err.Error(), token)
++	require.Contains(t, err.Error(), "<redacted>")
++}
