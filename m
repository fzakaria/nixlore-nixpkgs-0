From: "PileOfOxides" <PileOfOxides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gsocket: gsocket.conf not found
Date: Fri, 19 Dec 2025 18:37:16 +0000
Message-ID: <472466.c3676111642@nixpkgs.nixlore.dev>
In-Reply-To: <472466@nixpkgs.nixlore.dev>
References: <472466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472466#issuecomment-3676111642
X-GitHub-Login: PileOfOxides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick and Dirty Fix:
```nix
(gsocket.overrideAttrs (old: {
  postInstall = ''
    substituteInPlace $out/bin/{gsocket,gs-sftp,gs-mount} \
      --replace-fail "/etc/gsocket.conf" "$out/etc/gsocket.conf"
  '';
}))
```
