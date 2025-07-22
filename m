From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/55] mailsend-go: init at 1.0.10
Date: Tue, 22 Jul 2025 00:26:23 +0000
Message-ID: <427277.patch.64b861ffea57@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/64b861ffea57f533d9cdabf68c3f95fd2fae273a
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mailsend-go is a rewrite of mailsend in go.

mailsend is not receiving feature updates as of 2019-02-11.
---
 pkgs/tools/networking/mailsend-go/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/networking/mailsend-go/default.nix

diff --git a/pkgs/tools/networking/mailsend-go/default.nix b/pkgs/tools/networking/mailsend-go/default.nix
new file mode 100644
index 000000000000..ad8f67900658
--- /dev/null
+++ b/pkgs/tools/networking/mailsend-go/default.nix
@@ -0,0 +1,38 @@
+{ lib, fetchFromGitHub, gitUpdater, buildGoModule }:
+let
+  pname = "mailsend-go";
+
+  version = "1.0.10";
+
+  owner = "muquit";
+
+  rev-prefix = "v";
+
+  url = "https://github.com/${owner}/${pname}";
+in
+
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = pname;
+    rev = "${rev-prefix}${version}";
+    hash = "sha256-0coNy7gUhnC9LFVYUrgecmnwq7yW2UzisWc9iQdnh/Q=";
+  };
+
+  vendorHash = "sha256-Y6aAeMvQtWrTWHeNPymbUvwFQbEgdHy2DWm6emtZuxg=";
+
+  passthru.updateScript = gitUpdater {
+    inherit url rev-prefix;
+  };
+
+  meta = with lib; {
+    description = "Multi-platform command line tool to send mail via SMTP protocol";
+    homepage = url;
+    changelog = "https://raw.githubusercontent.com/${owner}/${pname}/${rev-prefix}${version}/ChangeLog.md";
+    license = licenses.mit;
+    maintainers = [ maintainers.jsoo1 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff9041c61f98..dc70d2393a70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4358,6 +4358,8 @@ with pkgs;
     libtool = if stdenv.hostPlatform.isDarwin then cctools else libtool;
   };
 
+  mailsend-go = callPackage ../tools/networking/mailsend-go { };
+
   mailutils = callPackage ../tools/networking/mailutils {
     sasl = gsasl;
   };
