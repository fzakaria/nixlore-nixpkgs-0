From: "akotro" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crowdsec-notification-http: init at 1.7.0
Date: Tue, 23 Sep 2025 20:53:42 +0000
Message-ID: <445639.patch.4ec337ab0204@nixpkgs.nixlore.dev>
In-Reply-To: <445639@nixpkgs.nixlore.dev>
References: <445639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445639/commits/4ec337ab0204f18186000a6d0c65561f4d16d1b9
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cr/crowdsec-notification-http/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/cr/crowdsec-notification-http/package.nix

diff --git a/pkgs/by-name/cr/crowdsec-notification-http/package.nix b/pkgs/by-name/cr/crowdsec-notification-http/package.nix
new file mode 100644
index 000000000000..8d89a38e68f7
--- /dev/null
+++ b/pkgs/by-name/cr/crowdsec-notification-http/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "crowdsec-notification-http";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "crowdsecurity";
+    repo = "crowdsec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/NTlj0kYCOMxShfoKdmouJTiookDjccUj5HFHLPn5HI=";
+  };
+
+  vendorHash = "sha256-7587ezh/9C69UzzQGq3DVGBzNEvTzho/zhRlG6g6tkk=";
+
+  buildPhase = ''
+    runHook preBuild
+
+    cd cmd/notification-http
+    go build -o notification-http
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D --mode=0755 notification-http -t $out/bin/
+    install -D --mode=0644 http.yaml -t $out/share/doc/crowdsec-notification-http
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://docs.crowdsec.net/docs/local_api/notification_plugins/http/";
+    changelog = "https://github.com/crowdsecurity/crowdsec/releases/tag/v${finalAttrs.version}";
+    description = "Crowdsec notification HTTP plugin";
+    license = lib.licenses.mit;
+    mainProgram = "notification-http";
+    maintainers = with lib.maintainers; [ akotro ];
+  };
+})
