From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mcp-gateway: init at 1.2.0
Date: Thu, 26 Feb 2026 10:33:01 +0000
Message-ID: <489276.rc2858233094@nixpkgs.nixlore.dev>
In-Reply-To: <489276.patch.46bcf9a43a57@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev> <489276.patch.46bcf9a43a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276#discussion_r2858233094
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-gateway/package.nix b/pkgs/by-name/mc/mcp-gateway/package.nix

```suggestion
nativeCheckInputs = [
    pytestCheckHook
  ];
```
Package has tests so enable them using `pytestCheckHook`.
If some tests require network connection or are failing disable them. See: https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook

If all tests don't work in the sandbox just do:
```nix
  # comment why
  doCheck = false;
```
