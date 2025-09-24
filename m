From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux
Date: Wed, 24 Sep 2025 19:48:45 +0000
Message-ID: <437788.c3330428509@nixpkgs.nixlore.dev>
In-Reply-To: <437788@nixpkgs.nixlore.dev>
References: <437788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437788#issuecomment-3330428509
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### If I didn't see the following with my own eyes, I wouldn't believe it!

For reference, I'm on 9e9231fc27b7acc0095e61efdafa69ddfe0da9ec. (I know I'm a bit behind.)

On two chemically clean identical 2-core VMs I've created i686.nix:

```nix
import ./. {
  localSystem.system = "i686-linux";
}
```

Then I stared the following commands:

* `nix-build -A linux --cores 1 i686.nix`
* `nix-build -A linux i686.nix`

The `--cores 1` VM can't build linux-config because of `error: option not set correctly: HIGHMEM4G (wanted 'y', got 'n')`. The other one succeeded and even started `building '/nix/store/jsb5kd1cqz6jins6pj405aqm9v8bmgi8-linux-6.12.48.drv'...` 🙈
