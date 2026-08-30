From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Start phasing out Gradle 8 due to anticipated deprecation
Date: Sun, 30 Aug 2026 04:42:25 +0000
Message-ID: <557905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557905
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is reasonable to assume that Gradle 10 will release at some point. As Gradle 8 is now the oldest-supported version of Gradle, it will become EOL when this happens. We cannot reasonably support Gradle 8 once it goes completely end-of-life.

## How to help

[Below](#the-list) is a list of in-tree consumers.

For each:
* Check if it builds with the latest version of Gradle. 
  * If it does, update references from `gradle_8` to:
    * `gradle_9` (if it relies on features that will be removed in Gradle 10; there should be a warning in the build log if this is the case)
    * `gradle` (if it does not rely on features scheduled for removal).
  * If it doesn't build with a newer Gradle, attempt to write a patch. 
    * **Submit it upstream first**, especially if upstream is active; the idea is that the fix would be included in the next release of the software, making a special Nixpkgs patch unnecessary and overall contributing to the health of the ecosystem.
    * If upstream is unresponsive and hasn't merged the PR by the time Gradle 10 is released, apply the patch locally.

Make sure to tag this issue (#557905) when making PRs in nixpkgs towards this.

## The list

- [ ] apksigner
- [ ] armitage
- [ ] atlauncher
- [ ] bandcamp-collection-downloader
- [ ] cie-middleware-linux
- [ ] freenet
- [ ] gpx-animator
- [ ] jadx
- [ ] json2cdn
- [ ] key
- [ ] keyboard-layout-editor
- [ ] keycloak.plugins.apple-identity-provider-keycloak
- [ ] keyspersecond
- [ ] libeufin
- [ ] marytts
- [ ] mucommander
- [ ] nextflow
- [ ] openjfx
- [ ] pdftk
- [ ] processing
- [ ] quarkdown
- [ ] scenic-view
- [ ] shattered-pixel-dungeon
- [ ] stirling-pdf
- [ ] umple

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557905
