From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] helix: document Perl grammar glibc workaround
Date: Fri, 02 Oct 2026 21:22:40 +0000
Message-ID: <569589.patch.5f8720ba2e73@nixpkgs.nixlore.dev>
In-Reply-To: <569589@nixpkgs.nixlore.dev>
References: <569589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569589/commits/5f8720ba2e735b23dffd2b423b0372f96741714c
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openai-codex/gpt-6-astra)
---
 pkgs/by-name/he/helix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 0929a4165142..dd877d391549 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -77,6 +77,9 @@ let
       };
     });
     tree-sitter-perl = prev.tree-sitter-perl.overrideAttrs {
+      # Avoid a collision with glibc 2.44's bsearch macro.
+      # Remove once the pinned Perl grammar includes:
+      # https://github.com/tree-sitter-perl/tree-sitter-perl/pull/220
       postPatch = ''
         rm src/bsearch.c
         substituteInPlace src/tsp_unicode.h \
