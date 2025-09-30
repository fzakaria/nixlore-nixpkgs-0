From: "Blake North" <blakelysnorth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: improve detection of non-bash shells
Date: Tue, 30 Sep 2025 22:27:29 +0000
Message-ID: <447600.patch.053d98565bd4@nixpkgs.nixlore.dev>
In-Reply-To: <447600@nixpkgs.nixlore.dev>
References: <447600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447600/commits/053d98565bd4f65c9d420f95f13b24963c1a9f90
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves NixOS#415487
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index f051ae6c7d44..523237558a62 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -4,7 +4,7 @@ __nixpkgs_setup_set_original=$-
 set -eu
 set -o pipefail
 
-if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 5 ]]; then
+if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 5 ]] && ! command -v shopt &> /dev/null; then
     echo "Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})"
     echo "Please install Bash 5 or greater to continue."
     exit 1
