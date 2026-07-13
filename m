From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Mon, 13 Jul 2026 09:58:50 +0000
Message-ID: <541251.rc3569686932@nixpkgs.nixlore.dev>
In-Reply-To: <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3569686932
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -76,18 +84,30 @@ def fetch_latest_version_builds(self):
> [...]
> +            # check that we've got a good response
> +            try:
> +                response.raise_for_status()
> +
> +            except requests.exceptions.HTTPError as e:
> +                print(e)
> +                return
> +            version.hash = response.json()["downloads"]["server:default"]["checksums"]["sha256"]

```suggestion
            hex_hash = response.json()["downloads"]["server:default"]["checksums"]["sha256"]
            raw_bytes = bytes.fromhex(hex_hash)
            
            base64_encoded = base64.b64encode(raw_bytes).decode('utf-8')
            
            version.hash  = f"sha256-{base64_encoded}"
```
Maybe keep the hashes in the `versions.json` in SRI format so we don't cause confusion?
This should could be its own function:

```python
def to_sri_hash(hex_hash: str) -> str:
  raw_bytes = bytes.fromhex(hex_hash)
  base64_encoded = base64.b64encode(raw_bytes).decode('utf-8')
  return f"sha256-{base64_encoded}"
```
