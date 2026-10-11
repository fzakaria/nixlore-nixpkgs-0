From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.alias: fix build
Date: Sun, 11 Oct 2026 19:26:41 +0000
Message-ID: <572927.patch.f116e68d3396@nixpkgs.nixlore.dev>
In-Reply-To: <572927@nixpkgs.nixlore.dev>
References: <572927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572927/commits/f116e68d3396de608f7f30a9a7a3fb7b2f852304
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wheel pins jinja2~=2.10, which pythonRuntimeDepsCheck rejects with
jinja2 3.1.6. The extension only uses jinja2.Template, which works fine
with jinja2 3, so relax the pin.

https://hydra.nixos.org/build/347306941

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 1b8ddbcaa8d1..c52cd134a21d 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -49,6 +49,8 @@
     propagatedBuildInputs = with python3Packages; [
       jinja2
     ];
+    # pinned to jinja2~=2.10, but only uses jinja2.Template, which works with jinja2 3
+    pythonRelaxDeps = [ "jinja2" ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
