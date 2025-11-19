From: "returnyx" <returnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: fails to load ffmpeg
Date: Wed, 19 Nov 2025 13:36:33 +0000
Message-ID: <461596.c3552754251@nixpkgs.nixlore.dev>
In-Reply-To: <461596@nixpkgs.nixlore.dev>
References: <461596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461596#issuecomment-3552754251
X-GitHub-Login: returnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Solution**: Explicitly add ffmpeg_7 (provides .61) to your shell.nix devShell and set LD_LIBRARY_PATH. This ensures the path is available on shell entry. Works for NixOS 25.11 (unstable).
`shell.nix` **Example**：
```nix
pkgs.mkShell {
  buildInputs = with pkgs; [
    audacity
    ffmpeg_7
  ];

  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [ pkgs.ffmpeg_7 ]}:$LD_LIBRARY_PATH
  '';
}
```
