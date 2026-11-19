From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clion,rider: can no longer be updated due to dependencies on unmaintained components
Date: Thu, 19 Nov 2026 13:33:10 +0000
Message-ID: <590447.c7010639076@nixpkgs.nixlore.dev>
In-Reply-To: <590447@nixpkgs.nixlore.dev>
References: <590447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590447#issuecomment-7010639076
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, did some digging and i have identified this mysterious `libmsalruntime.so` as specifically [Microsoft.Identity.Client.NativeInterop 0.19.4 (8/8/2025)](https://www.nuget.org/packages/Microsoft.Identity.Client.NativeInterop/0.19.4) - at least's a direct match on NT_GNU_BUILD_ID with that package's .nupkg/runtimes/linux-64/native/libmsalruntime.so

seems to be used for at least nuget authentication in resharper, which *may* not be applicable for clion, but it's still the same underlying engine.
