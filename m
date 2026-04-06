From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: 3.15.3 -> 3.17.3
Date: Mon, 06 Apr 2026 08:09:37 +0000
Message-ID: <502795.c4191061479@nixpkgs.nixlore.dev>
In-Reply-To: <502795@nixpkgs.nixlore.dev>
References: <502795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502795#issuecomment-4191061479
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me in nixpkgs-review:
```
       Last 25 log lines:
       > setting interpreter of /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/bin/.ocenaudio-wrapped
       > searching for dependencies of /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/bin/.ocenaudio-wrapped
       >     libqtocenai.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libqtocen.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libQt6Concurrent.so.6 -> found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
       >     libocen.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libQt6Widgets.so.6 -> found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
       >     libQt6Gui.so.6 -> found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
       >     libqtocenmixer.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libqtocennetwork.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libQt6Network.so.6 -> found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
       >     libqtocencore.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libiaudio.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libQt6Core.so.6 -> found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
       >     libbase.so.3.17 -> found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
       >     libstdc++.so.6 -> found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
       > setting RPATH to: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib:/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib:/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
       > setting interpreter of /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/bin/ocenvst
       > searching for dependencies of /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/bin/ocenvst
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libqtocenai.so.3.15 wanted by /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib/libqtocendemucs.so.3.15.4
       > error: auto-patchelf could not satisfy dependency libqtocencore.so.3.15 wanted by /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib/libqtocendemucs.so.3.15.4
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/g7mqi7d2d9abs1gq63vfvfz5bg6qk3p9-ocenaudio-3.17.3.drv
error: Cannot build '/nix/store/d9ac4p9qra3rqsmyl980r9sjrc4ajq1q-review-shell.drv'.
       Reason: 1 dependency failed.
```
