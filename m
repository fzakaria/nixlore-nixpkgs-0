From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java 25 Support Tracking Issue
Date: Thu, 02 Oct 2025 16:11:16 +0000
Message-ID: <430389.c3362026651@nixpkgs.nixlore.dev>
In-Reply-To: <430389@nixpkgs.nixlore.dev>
References: <430389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430389#issuecomment-3362026651
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The goal is to have jdk25 and `native-image` in my PATH.
> 
> ```
> environment.systemPackages = [
>   pkgs.jdk25
>   pkgs.graalvmPackages.graalvm-ce
> ]
> ```
> 
> but I'm getting this build error
> 
> ```
> ┃        last 5 log lines:
> ┃        > pkgs.buildEnv error: two given paths contain a conflicting subpath:
> ```
> 
> Seems I can only have one or the other?

Yes, you should install one or the other. Both are JDKs and contain many of the same binaries, e.g. `java`, `javac`, etc., so the error you are seeing is the expected (correct) behavior.

The easiest solution would be to just install `graalvm-ce` because it is an implementation of jdk25 and provides all the needed jdk25 tools. There are fancier, more complicated solutions if you absolutely want the default jdk25 and `native-image` in your PATH.
