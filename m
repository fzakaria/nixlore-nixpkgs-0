From: "AereNaim" <AereNaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multiviewer-for-f1: stuck at 2.8.4 in unstable (2 months behind; upstream API change broke the updateScript)
Date: Tue, 24 Nov 2026 02:06:20 +0000
Message-ID: <592381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592381
X-GitHub-Login: AereNaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`multiviewer-for-f1` in nixos-unstable has been stuck at **2.8.4** since 2026-08-26 (https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/by-name/mu/multiviewer-for-f1/package.nix). Upstream has moved on substantially — current release is **2.17.3** (2026-11-21, via https://api.multiviewer.app/api/v1/releases/latest/), including a full Player V2 migration ahead of Player V1's removal on 2027-02-01.

The package's own `updateScript` appears to be broken by an upstream API change: the releases API no longer returns a numeric `id` for the `linux_deb` download (it now returns `id: null` and direct versioned URLs), but the update script builds the download URL as `https://releases.multiviewer.app/download/${id}/multiviewer_<version>_amd64.deb` and does `sed "s/id = \"[0-9]*\"/id = \"$id\"/"`. With `id = null` this produces a nonsense URL and the automated bump fails.

The legacy `/download/<id>/` URL does still work with the old id (`518116281`) for the current version, so a manual bump should be straightforward:
```
version = "2.17.3";
src = fetchurl {
  url = "https://releases.multiviewer.app/v/2.17.3/1/warf8H0Z5LEHa5VkzA9c4947wakf8v7i/multiviewer_2.17.3_amd64.deb";
  hash = "sha256-...";
};
```
(alternatively keep the legacy `download/518116281/multiviewer_2.17.3_amd64.deb` form).

The update script also needs fixing to grab `url` directly from the API response instead of synthesizing it from `id`.

### Notify maintainers

@maintainers cc @babeuh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592381
