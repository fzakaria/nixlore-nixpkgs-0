From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Wed, 04 Nov 2026 23:54:03 +0000
Message-ID: <507233.c6645526914@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6645526914
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenASAR is mostly unmaintained now, so this probably won't get fixed upstream, but you can override it to fix the stale OpenH264 path and remove the `EnableDrDc` flag that causes GPU crashes:

```nix
pkgs.openasar.overrideAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    substituteInPlace src/cmdSwitches.js \
      --replace-fail 'libopenh264-2.5.1-linux64.7.so' \
        'libopenh264-2.7.0-linux64.8.so' \
      --replace-fail 'EnableDrDc,' ""
  '';
})
```
