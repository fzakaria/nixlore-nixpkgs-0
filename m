From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swww: rename to awww, 0.11.2 -> 0.12.0
Date: Sun, 22 Mar 2026 22:42:53 +0000
Message-ID: <459649.c4107133685@nixpkgs.nixlore.dev>
In-Reply-To: <459649@nixpkgs.nixlore.dev>
References: <459649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459649#issuecomment-4107133685
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprpanel is not updated for renamed binaries, so this PR breaks it. Can you add something like

```nix
writeShellScript "swww" ''
  exec awww "$@"
''
```

as a `swww-compat-stub` package or just into hyprpanel's buildInputs, so I won't have to, please?
