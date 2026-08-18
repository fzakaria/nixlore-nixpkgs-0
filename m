From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] devolo-cockpit: use nix-prefetch-url in update.sh
Date: Tue, 18 Aug 2026 23:19:47 +0000
Message-ID: <554109.patch.78a7bd8fa31c@nixpkgs.nixlore.dev>
In-Reply-To: <554109@nixpkgs.nixlore.dev>
References: <554109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554109/commits/78a7bd8fa31cc715d6aa881aeff4e79bdbdf9cee
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devolo-cockpit/update.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devolo-cockpit/update.sh b/pkgs/by-name/de/devolo-cockpit/update.sh
index ef173ab09559..aae3e0d2969d 100755
--- a/pkgs/by-name/de/devolo-cockpit/update.sh
+++ b/pkgs/by-name/de/devolo-cockpit/update.sh
@@ -12,9 +12,13 @@ DARWIN_URL="$(echo "$HTML" | grep -o 'https://[^"]*devolo-cockpit[^"]*\.dmg' | h
 LATEST_VERSION="$(echo "$LINUX_URL" | sed -E 's/.*devolo-cockpit-v([0-9]+(-[0-9]+)*)(-linux)?\.zip/\1/' | tr '-' '.')"
 CURRENT_VERSION="$(nix --extra-experimental-features nix-command eval -f "$PACKAGE_DIR/sources.nix" --raw version || :)"
 
+prefetch_sri() {
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$1")"
+}
+
 if [[ "$CURRENT_VERSION" != "$LATEST_VERSION" ]] || [[ "${1:-}" == "--force" ]]; then
-  LINUX_HASH="$(nix --extra-experimental-features nix-command store prefetch-file --json "$LINUX_URL" | jq -r .hash)"
-  DARWIN_HASH="$(nix --extra-experimental-features nix-command store prefetch-file --json "$DARWIN_URL" | jq -r .hash)"
+  LINUX_HASH="$(prefetch_sri "$LINUX_URL")"
+  DARWIN_HASH="$(prefetch_sri "$DARWIN_URL")"
 
   cat <<EOF > "$PACKAGE_DIR/sources.nix"
 {
