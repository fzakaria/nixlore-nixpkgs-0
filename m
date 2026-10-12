From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electrs: fix update script to verify SSH instead of GPG key
Date: Mon, 12 Oct 2026 20:47:45 +0000
Message-ID: <573362.patch.dffee31b3da9@nixpkgs.nixlore.dev>
In-Reply-To: <573362@nixpkgs.nixlore.dev>
References: <573362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573362/commits/dffee31b3da9fb16cb8645e74e8d55b221acc7c5
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electrs/update.sh | 32 +++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/el/electrs/update.sh b/pkgs/by-name/el/electrs/update.sh
index ef6a1ac123e0..e6c15437ac54 100755
--- a/pkgs/by-name/el/electrs/update.sh
+++ b/pkgs/by-name/el/electrs/update.sh
@@ -4,7 +4,7 @@ set -euo pipefail
 
 trap 'echo "Error at ${BASH_SOURCE[0]}:$LINENO"' ERR
 
-# Fetch latest release, GPG-verify the tag, update derivation
+# Fetch latest release, SSH-verify the tag, update derivation
 
 scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
 nixpkgs=$(realpath "$scriptDir"/../../../..)
@@ -12,29 +12,33 @@ nixpkgs=$(realpath "$scriptDir"/../../../..)
 oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).electrs.version" | tr -d '"')
 version=$(curl -s --show-error "https://api.github.com/repos/romanz/electrs/releases/latest" | jq -r '.tag_name' | tail -c +2)
 
-if [[ $version == $oldVersion ]]; then
+if [[ $version == "$oldVersion" ]]; then
   echo "Already at latest version $version"
   exit 0
 fi
 echo "New version: $version"
 
-tmpdir=$(mktemp -d /tmp/electrs-verify-gpg.XXX)
-repo=$tmpdir/repo
-trap "rm -rf $tmpdir" EXIT
+tmpdir=$(mktemp -d "/tmp/electrs-verify-ssh.XXXXXX")
+repo="${tmpdir}/repo"
+trap 'rm -rf "$tmpdir"' EXIT
 
-git clone --depth 1 --branch v${version} -c advice.detachedHead=false https://github.com/romanz/electrs $repo
-git -C $repo checkout tags/v${version}
+git clone --depth 1 --branch "v${version}" -c advice.detachedHead=false https://github.com/romanz/electrs "$repo"
+git -C "$repo" checkout "tags/v${version}"
 
-export GNUPGHOME=$tmpdir
 echo
-echo "Fetching romanz's key"
-gpg --keyserver hkps://keys.openpgp.org --recv-keys 15c8c3574ae4f1e25f3f35c587cae5fa46917cbb 2> /dev/null
+echo "Configuring allowed signers for SSH tag verification"
+
+# Romanz's public SSH Key from: https://github.com/romanz/keys
+echo "git@romanzey.de ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAZVq/3fgkildjN/MqEnhrP5550sDpFzGxMwevr5q/9w" > "${tmpdir}/allowed_signers"
+git -C "$repo" config gpg.format ssh
+git -C "$repo" config gpg.ssh.allowedSignersFile "$tmpdir/allowed_signers"
+
 echo
-echo "Verifying commit"
-git -C $repo verify-tag v${version}
+echo "Verifying tag"
+git -C "$repo" verify-tag "v${version}"
 
-rm -rf $repo/.git
-hash=$(nix --extra-experimental-features nix-command hash path $repo)
+rm -rf "$repo/.git"
+hash=$(nix --extra-experimental-features nix-command hash path "$repo")
 
 (cd "$nixpkgs" && update-source-version electrs "$version" "$hash" && update-source-version electrs --ignore-same-version --source-key=cargoDeps.vendorStaging)
 echo
