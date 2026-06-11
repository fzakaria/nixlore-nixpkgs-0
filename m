From: "granars" <granars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ollama-*_0.24.0_=E2=86=92_0.30.5?=
Date: Thu, 11 Jun 2026 12:32:42 +0000
Message-ID: <528493.c4680575523@nixpkgs.nixlore.dev>
In-Reply-To: <528493@nixpkgs.nixlore.dev>
References: <528493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528493#issuecomment-4680575523
X-GitHub-Login: granars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I currently have ollama 0.30.5 available in nixos-unstable but although I have installed Xcode and the Metal toolchain my nix darwin update fails with:
> 
> ollama> CMake Error at cmake/local.cmake:44 (message): ollama> MLX Metal requires Xcode's Metal toolchain. Install Xcode, run `sudo ollama> xcode-select -s /Applications/Xcode.app/Contents/Developer`, then install ollama> the Metal toolchain with `xcodebuild -downloadComponent MetalToolchain`. ollama> Call Stack (most recent call first): ollama> cmake/local.cmake:83 (ollama_check_metal_toolchain) ollama> cmake/local.cmake:97 (ollama_default_mlx_backends) ollama> CMakeLists.txt:66 (include)
> 
> I checked the /nix/store/c08145pfzdipdjaz3fldkfcbpr7dhy55-source/cmake/local.cmake file and it either can't find xcrun ( which xcrun --> /usr/bin/xcrun ) or it can't find the version with it but running the command in line 40 of cmake.local in my normal zsh correctly returns 400 and that should be ok with the check for "^[0-9]+$ Can't understand why this test fails as I can manually run them all ok.

Did you find a fix for this? 

Interestingly, I haven't had Xcode installed up until this point and Ollama has been running fine for me. Now I have tried to update, it is giving me the same error as you.
