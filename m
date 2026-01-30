From: "Nymphium" <s1311350@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPnpmDeps: Pass `--no-run-if-empty` to xargs to prevent running `chmod` without args
Date: Fri, 30 Jan 2026 08:50:32 +0000
Message-ID: <485258.patch.35570cba646b@nixpkgs.nixlore.dev>
In-Reply-To: <485258@nixpkgs.nixlore.dev>
References: <485258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485258/commits/35570cba646b55b01bd7d642d78131af5c321601
X-GitHub-Login: Nymphium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index f5dda516ded0..858978200fe7 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -157,9 +157,9 @@ in
             # See https://github.com/NixOS/nixpkgs/pull/350063
             # See https://github.com/NixOS/nixpkgs/issues/422889
             if [[ ${toString fetcherVersion} -ge 2 ]]; then
-              find $storePath -type f -name "*-exec" -print0 | xargs -0 chmod 555
-              find $storePath -type f -not -name "*-exec" -print0 | xargs -0 chmod 444
-              find $storePath -type d -print0 | xargs -0 chmod 555
+              find $storePath -type f -name "*-exec" -print0 | xargs --no-run-if-empty -0 chmod 555
+              find $storePath -type f -not -name "*-exec" -print0 | xargs --no-run-if-empty -0 chmod 444
+              find $storePath -type d -print0 | xargs --no-run-if-empty -0 chmod 555
             fi
 
             if [[ ${toString fetcherVersion} -ge 3 ]]; then
