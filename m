From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 2.0.6 -> 2.0.8
Date: Fri, 22 May 2026 11:06:20 +0000
Message-ID: <517346.c4518103495@nixpkgs.nixlore.dev>
In-Reply-To: <517346@nixpkgs.nixlore.dev>
References: <517346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517346#issuecomment-4518103495
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar The problem is you are adding this context sensitivity that is going to break it every update. Why didn't you address this at all in your response, even though this was my main point?

For example you have this huge commend included in your diff:

> ```diff
> -if(APPLE)
> +if(APPLE OR TRUE)
>      # In version 8.15.0, libcurl dropped support for Secure Transport, because it
>      # does not implement TLS 1.3. Unfortunately, there was no replacement Network.framework implementation,
>      # so on macOS we're forced to use the macOS SDK version of libcurl, including libcurl's own OpenSSL-analogue.
> ```

If upstream rewords this comment, or just changes one letter, your patch BREAKS. Our changes have noting to do with this comment, yet it will still cause our patch to break. Even if they just reorder the call, its breaking.


> It is much easier to maintain and read a patch when you have the full context available.

How is this `APPLE OR TRUE` easy to read? It is very intransparent and you don't know whats happening or why exactly we set this, because the `actual` important next line `find_package(curl)` is **completely hidden**. People just see this "APPLE OR TRUE"  in the diff and are confused what it does.
I don't know why you didn't just patch include curl directly, because that's actually what we are editing
```diff
-include(dependencies/curl.cmake)
+find_package(CURL REQUIRED)
+set(CURL_INCLUDE_DIR ${CURL_INCLUDE_DIRS})
```
This would be much more readable than the `APPLE OR TRUE`  (but still has the same context-dependency problems).
---

> ```diff
> +find_package(LibLZMA REQUIRED)
> +if(NOT LIBLZMA_FOUND)
>  include(dependencies/xz.cmake)
> +endif()
> ```

Also, why are you adding this unneccessary confusing if statement, it is never going to be `true` anyway. If it ever evaluates to `true`, then something has gone terribly wrong and our build should fail. Why not just do:
```diff
-include(dependencies/xz.cmake)
+find_package(LibLZMA REQUIRED)
```
---


> Here's my workflow:
> 
> ```sh
> git clone https://github.com/raspberrypi/rpi-imager && cd rpi-imager
> $EDITOR src/CMakeLists.txt # etc..
> git diff > ../nixpkgs/pkgs/by-name/rp/rpi-imager/remove-vendoring.patch && nix build -Lf ../nixpkgs rpi-imager
> ```

You are omitting most of the tedious work. First of all, most of the time the original patch is broken. You are making the `$EDITOR src/CMakeLists.txt` command look like its just some quick one liner, meanwhile you would have to
- Find ALL THE EDITED lines of the broken patch
- **Tediously** type out or copy over ALL THE EDITS to the correct places

And after that you are not even done yet. After generating the patch, You would have to:

- Do a test build, just to generate the new hash for the patch.
- Put the new hash in the package.nix
- Build again, noticing your patch doesn't solve the problem.
- Start over again, having to regenerate the patch and hash again

Meanwhile, the substituteInPlace workflow looks like this:

> $EDITOR package.nix

DONE. no cloning the source repository. no tediously copying all the broken patch changes over. no regenerating patch and hash. no breaking every update. 

---

I don't think you are going to change your mind, so i will close my PR.
btw, that's completely fine and i don't want to disrupt your workflow.

There is another PR that made the changes using a patch: https://github.com/NixOS/nixpkgs/pull/522022
I would be thankful if you review and approve that PR, instead of mine.
