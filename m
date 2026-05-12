From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/toplevel: avoid elaborating crossSystem if not passed
Date: Tue, 12 May 2026 02:05:42 +0000
Message-ID: <519223.patch.75429919df44@nixpkgs.nixlore.dev>
In-Reply-To: <519223@nixpkgs.nixlore.dev>
References: <519223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519223/commits/75429919df44a2b9d036da4f2fca26cf6202a277
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Later on, `if crossSystem0 == null` is performed to avoid a
`lib.systems.elaborate` if possible. We'd like to take that chance!
---
 pkgs/top-level/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 12fdbed08197..42df9d2fc674 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -44,7 +44,7 @@ in
   localSystem,
 
   # The system packages will ultimately be run on.
-  crossSystem ? localSystem,
+  crossSystem ? null,
 
   # Allow a configuration attribute set to be passed in as an argument.
   config ? { },
