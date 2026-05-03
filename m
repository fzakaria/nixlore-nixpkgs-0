From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: LinkageError occurred while loading main class com.ubnt.ace.Launcher
Date: Sun, 03 May 2026 09:21:41 +0000
Message-ID: <516063.c4365843106@nixpkgs.nixlore.dev>
In-Reply-To: <516063@nixpkgs.nixlore.dev>
References: <516063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516063#issuecomment-4365843106
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the required java runtime isn't pulled from the package but has to be specified separately. And because my main system is 25.11 it pulls the default value there instead of the one set in unstable. So I have to do:

```
  services.unifi = {
    enable = true;
    openFirewall = true;
    initialJavaHeapSize = 4096;
    unifiPackage = nixos-unstable.pkgs.unifi; # nixos-25.11's unifi package is marked as insecure
    jrePackage = pkgs.jdk25_headless;
  };
```

However I do feel like for best nix-ways that should be pulled from what the unifiPackage is built against by default though. So I'm going to leave this ticket open.

Edit: Feel free to close if it is just not possible for java.
