From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: update script is broken at images-versions
Date: Fri, 01 Aug 2025 21:20:26 +0000
Message-ID: <430227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430227
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: update script is broken at images-versions

See:
- https://github.com/NixOS/nixpkgs/pull/429806#discussion_r2248867826 
- https://github.com/NixOS/nixpkgs/pull/429505#discussion_r2248869354
- https://github.com/NixOS/nixpkgs/pull/430620

I did try to fix this, my fix attempt went:
```
IMAGES_ARCHIVES=$($CURL "https://api.github.com/repos/k3s-io/k3s/releases/tags/v${K3S_VERSION}" | \
    # Filter the assets so that only zstd archives and text files that have "images" in their name remain
    jq -r '.assets[] | select(.name | (contains("images") and (endswith(".tar.zst") or endswith("k3s-images.txt")))) |
        "\(.name) \(.browser_download_url)"')
```
Which gets to list the 4 expected files. Then there is something I don't understand:
- How [images-list](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/update-script.sh#L79) / `k3s-images.txt` hash is being generated?
  - https://github.com/NixOS/nixpkgs/pull/375610

I made this work by injecting: 
> $($CURL "https://github.com/k3s-io/k3s/releases/download/v${K3S_VERSION}/k3s-images.txt" | sha256sum | cut -d' ' -f1)  k3s-images.txt"

into $SHA256_HASHES, but does that make sense?
Humm... I don't fully understand the INITIAL problem. Confused.

But I seem to have restored the functionality of update script in PR [#430720](https://github.com/NixOS/nixpkgs/pull/430720) but my understanding of fundamental issue is faulty.

CC @NixOS/k3s

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430227
