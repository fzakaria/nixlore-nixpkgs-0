From: "jodizzle" <github.35h77@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: Wrap `passmenu` when installing extensions
Date: Sun, 04 Oct 2026 20:41:54 +0000
Message-ID: <570275.patch.39aecb710a8d@nixpkgs.nixlore.dev>
In-Reply-To: <570275@nixpkgs.nixlore.dev>
References: <570275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570275/commits/39aecb710a8d5875b1f78a5d9196e0620e243cf4
X-GitHub-Login: jodizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defining `pass` extensions to use inside `withExtensions` produces a
version of the `pass` command wrapped with an env var pointing to the
extensions folder.  However, `passmenu` is not wrapped.  This means that
`passmenu` will reference the unwrapped version of `pass`, without
extensions supported.

Fix this by wrapping `passmenu` in the same way as `pass`.
---
 pkgs/by-name/pa/pass/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
index 9efc93c89390..ddb377f32874 100644
--- a/pkgs/by-name/pa/pass/package.nix
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -75,6 +75,10 @@ let
 
         wrapProgram $out/bin/pass \
           --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
+      ''
+      + lib.optionalString dmenuSupport ''
+        wrapProgram $out/bin/passmenu \
+          --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
       '';
       meta.mainProgram = "pass";
     };
