From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: 3.0.0-beta.10 -> 3.0.0-beta.33
Date: Mon, 10 Aug 2026 16:50:15 +0000
Message-ID: <551175.c5243284201@nixpkgs.nixlore.dev>
In-Reply-To: <551175@nixpkgs.nixlore.dev>
References: <551175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551175#issuecomment-5243284201
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the following helper script to obtain those hashes.

```shell
version="3.0.0-beta.33"

printf '  version = "%s";\n' "${version}"
printf '  srcs = {\n'

for source in \
  'x86_64-linux|Azure.Mcp.Server-linux-x64-native.zip' \
  'aarch64-linux|Azure.Mcp.Server-linux-arm64.zip' \
  'x86_64-darwin|Azure.Mcp.Server-osx-x64.zip' \
  'aarch64-darwin|Azure.Mcp.Server-osx-arm64.zip'
do
  system="${source%%|*}"
  asset="${source#*|}"
  url="https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/${asset}"
  hash="$(nix-prefetch-url --type sha256 --unpack "${url}" 2> >(sed '/^path is .*$/d' >&2))"
  sri_hash="$(nix hash convert --from nix32 --to sri --hash-algo sha256 "${hash}")"

  printf '    %s = {\n' "${system}"
  printf '      url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/%s";\n' "${asset}"
  printf '      hash = "%s";\n' "${sri_hash}"
  printf '    };\n'
done

printf '  };\n'
```
