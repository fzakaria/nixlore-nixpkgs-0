From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anonymousoverflow: init at 1.14.1
Date: Thu, 14 May 2026 04:26:28 +0000
Message-ID: <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
In-Reply-To: <520004@nixpkgs.nixlore.dev>
References: <520004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520004/commits/6beef34f4e76cb495e2bedb4680ba64be645c605
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/an/anonymousoverflow/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/an/anonymousoverflow/package.nix

diff --git a/pkgs/by-name/an/anonymousoverflow/package.nix b/pkgs/by-name/an/anonymousoverflow/package.nix
new file mode 100644
index 000000000000..7319cf20081d
--- /dev/null
+++ b/pkgs/by-name/an/anonymousoverflow/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "anonymousoverflow";
+  version = "1.14.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "httpjamesm";
+    repo = "AnonymousOverflow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QhxvIgFGFLfLg4Oh+FjfzNajBYTmabDw0GMdVFvUMsw=";
+  };
+
+  vendorHash = "sha256-P3kUGFJhj/pTNeVTwtg4IqhoHBH9rROfkr+ZsrUtmdo=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  env.CGO_ENABLED = 0;
+
+  postInstall = ''
+    install -d $out/share/anonymousoverflow
+    cp -r templates public $out/share/anonymousoverflow/
+
+    wrapProgram $out/bin/anonymousoverflow \
+      --chdir "$out/share/anonymousoverflow"
+  '';
+
+  meta = {
+    description = "Privacy-friendly alternative frontend for Stack Overflow";
+    longDescription = ''
+      AnonymousOverflow is a lightweight server-side rendered frontend for
+      Stack Overflow threads that proxies requests through the instance.
+    '';
+    homepage = "https://github.com/httpjamesm/AnonymousOverflow";
+    changelog = "https://github.com/httpjamesm/AnonymousOverflow/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "anonymousoverflow";
+  };
+})
