From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadlmidi: init at 1.6.2.1
Date: Tue, 24 Nov 2026 14:44:31 +0000
Message-ID: <592272.c7134871900@nixpkgs.nixlore.dev>
In-Reply-To: <592272@nixpkgs.nixlore.dev>
References: <592272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592272#issuecomment-7134871900
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the amazing feedback! I will get something submitted upstream for the CMake and tests. Everything else should be addressed now. I had to add `!stdenv.hostPlatform.isStatic` to the VLC input as `libglvnd` [sets this](https://github.com/NixOS/nixpkgs/blob/2786a2a72088ecf32aea5b3ec52099e6a7cff78f/pkgs/by-name/li/libglvnd/package.nix#L118).

```
error: Refusing to evaluate package 'libglvnd-1.7.0' in …/pkgs/by-name/li/libglvnd/package.nix:98 because it is not available on the requested hostPlatform:
    hostPlatform.system = "x86_64-linux"
    package.meta.platforms = [ "x86_64-linux" "aarch64-darwin" … ]
    package.meta.badPlatforms = [
      {
        isStatic = true;
        parsed = { };
      }
    ]
```
