From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Sat, 05 Dec 2026 10:57:23 +0000
Message-ID: <591713.c7436825650@nixpkgs.nixlore.dev>
In-Reply-To: <591713@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#issuecomment-7436825650
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I successfully used four nixpkgs plugins on darwin: `obs-source-switcher`, `obs-mute-filter`, `obs-vintage-filter`, `obs-shaderfilter`
> 
> But I noticed `wrapOBS` crashes on darwin when the scene has a browser source. Plain `obs-studio` doesn't. To reproduce I tried `obs-source-switcher` enabled locally (platforms enabled, plus `-DCMAKE_FRAMEWORK_PATH=${obs-studio}/Frameworks`).
> 
> CEF looks for `OBS Helper.app` by the name of the running program, and the wrapper renames the program to `.OBS-wrapped`.
> 
> I fixed it with the diff below, give it a try and adjust, since you are more familiar with the package:
> 
> ```diff
> --- a/pkgs/applications/video/obs-studio/wrapper.nix
> +++ b/pkgs/applications/video/obs-studio/wrapper.nix
>        for entry in $original/Contents/*; do
> -        if [ ''${entry##*/} != MacOS ]; then ln -s $entry $app/Contents/; fi
> +        case ''${entry##*/} in
> +          MacOS | Info.plist) ;;
> +          *) ln -s $entry $app/Contents/ ;;
> +        esac
>        done
> @@
> -      mv $app/Contents/MacOS/OBS $app/Contents/MacOS/.OBS-wrapped
> -      makeBinaryWrapper $app/Contents/MacOS/.OBS-wrapped $app/Contents/MacOS/OBS \
> +      # CEF looks for its helpers (OBS Helper.app) by the name of the running
> +      # executable, so that one stays OBS, and the bundle starts the wrapper.
> +      sed '/CFBundleExecutable/{n;s/OBS/obs-wrapper/;}' $original/Contents/Info.plist \
> +        > $app/Contents/Info.plist
> +      makeBinaryWrapper $app/Contents/MacOS/OBS $app/Contents/MacOS/obs-wrapper \
> @@
> -      ln -s ../Applications/OBS.app/Contents/MacOS/OBS $out/bin/obs
> +      ln -s ../Applications/OBS.app/Contents/MacOS/obs-wrapper $out/bin/obs
> ```
> 
> macOS then shows "obs-wrapper" in its privacy settings, so a nicer name is welcome.
> 
> And the diff for the plugins, if you want to go deeper into it. A separate PR should be fine too. This is not optimal because the CMAKE_FRAMEWORK_PATH lines repeat in every plugin. obs-studio could set that path itself, but I didn't try that yet:
> Optional: enable four plugins on darwin
> 
> obs-shaderfilter works with OpenGL, the default, but not with Metal.

Thanks a lot for testing the plugins and tracking down the crash!  I took your approach. OBS keeps its name, and the wrapped bundle's CFBundleExecutable is the wrapper, which I named OBS Studio (the bundle's display name) instead of obs-wrapper, so that's the name macOS shows in its privacy settings.

I'd like to do the plugins in a follow-up PR which needs a lot of work, so this one stays about OBS itself. I built all of them on darwin earlier. About 15 build once they can find libobs, some need small fixes, and many use obs-plugintemplate's CMake, which only allows Xcode on macOS.
