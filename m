From: "Underknowledge" <Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: widevine-cdm: x86 Google CDN returns 404
Date: Thu, 21 Aug 2025 22:16:13 +0000
Message-ID: <435671.c3212234050@nixpkgs.nixlore.dev>
In-Reply-To: <435671@nixpkgs.nixlore.dev>
References: <435671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435671#issuecomment-3212234050
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the impatient 

```nix
  programs.chromium = {
    enable = true;
    package = (pkgs.chromium.override { 
      enableWideVine = true;
      widevine-cdm = pkgs.widevine-cdm.overrideAttrs (oldAttrs: {
        src = pkgs.fetchzip {
          url = "https://alien.slackbook.org/slackbuilds/chromium-widevine-plugin/build/4.10.2891.0-linux-x64.zip" ;
          hash = "sha256-ZO6FmqJUnB9VEJ7caJt58ym8eB3/fDATri3iOWCULRI";

          ## builds just fine, but fails to play DRM content - PEBCAK?
          #url = "https://dl.google.com/widevine-cdm/1.4.9.1088-linux-x64.zip";
          #hash = "sha256-AT/LlX1q5LuoB+xxgYRQlEKhhCmw37q7FET3IavSzJo";

          stripRoot = false;
        };
      });
    });
    commandLineArgs = [
``` 
~~another way From the Discord that does not rely on overwrites~~

```
// IIRC, If you don't want to override anything, you can just get the zip file from https://web.archive.org/web/20250725071306/https://dl.google.com/widevine-cdm/4.10.2891.0-linux-x64.zip and manually add it to the store with nix store add ...
// not working, but can be used in pkgs.fetchzip.url
```
