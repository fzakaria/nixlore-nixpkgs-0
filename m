From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Sat, 04 Apr 2026 19:50:24 +0000
Message-ID: <506470.c4187650022@nixpkgs.nixlore.dev>
In-Reply-To: <506470@nixpkgs.nixlore.dev>
References: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470#issuecomment-4187650022
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AIUI, you said this was because Foundation now pulls in libxml2 which then pulls in ICU, right?

That’s how it’s getting pulled now. I didn’t check earlier versions of macOS. It could be that we were compatible enough before.

> Doesn’t that mean that even when the C ABI is being used, we might be mixing two separate versions, and that this also applies to libxml2? Does Foundation always call into the system version, always call into our version, or not reliably call into either? (e.g. if a symbol is present in one but not the other it seems like mixing versions would happen, right?)
> 
> It feels like two‐level namespaces should help prevent this, but I’m not sure – is the problem that .NET is not using an absolute path to refer to ICU (and therefore `/usr/lib/libicucore.A.dylib` can be confused with `/nix/store/…/lib/libicucore.A.dylib`), or that two‐level namespaces only use the basename of the library? (Is it related to the thing where dynamic libraries know what their own name is?)

.NET links against `libicucore`. The stack trace in the crash starts in our build of it and somehow ends up in the system one. Maybe it’s due to how we build it (by reexporting the libraries from their standard names), but adding a suffix to the C++ symbols fixes the crash.

> I’m worried that this is either a more general problem that seems tricky to solve – we’d have to ensure that library names are always disjoint from system ones, perhaps? – or else just a symptom of a problem elsewhere (our `darwin.ICU` having a bad library name field, or .NET linking to it weirdly, or …).

Two-level namespaces should be fine in most cases. If .NET has problems in the future, we could switch to relinking all the object files like how Apple does it, but it’s more work versus just ensuring the symbols don’t clash.
