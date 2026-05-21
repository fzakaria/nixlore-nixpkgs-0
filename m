From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meshtasticd
Date: Thu, 21 May 2026 15:13:51 +0000
Message-ID: <521952.c4509646155@nixpkgs.nixlore.dev>
In-Reply-To: <521952@nixpkgs.nixlore.dev>
References: <521952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521952#issuecomment-4509646155
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PlatformIO seems to save timestamps for the dependencies to a JSON file (`platformio-deps-native/core/.cache/downloads/usage.db`). The Library Manager then seems to check if any download is older than a month and if so, downloads it again: https://github.com/platformio/platformio-core/blob/develop/platformio/package/manager/_download.py#L29

As a quick and dirty fix, I overrode the preConfigure block to add a jq call which sets all the timestamps to the current date, making PlatformIO think the dependencies were just downloaded:

```nix
pkgs.meshtasticd.overrideAttrs (finalAttrs: prevAttrs: {        
  nativeBuildInputs = [ pkgs.jq ] ++ prevAttrs.nativeBuildInputs;                                    
  preConfigure = ''                                                       
    ${prevAttrs.preConfigure}                                             
    jq "map_values($(date +%s))" platformio-deps-native/core/.cache/downloads/usage.db > usage_new.db
    mv usage_new.db platformio-deps-native/core/.cache/downloads/usage.db 
  '';                                                                     
});                                                                       
```

Ideally, there would be a toggle for PlatformIO to disable any network requests and instead throw an error if dependencies are missing, but I have not found anything in the docs.
