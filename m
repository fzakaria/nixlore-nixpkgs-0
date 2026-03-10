From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7_0: Init at 7.0.0
Date: Tue, 10 Mar 2026 21:48:21 +0000
Message-ID: <461231.rc2914661962@nixpkgs.nixlore.dev>
In-Reply-To: <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
References: <461231@nixpkgs.nixlore.dev> <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461231#discussion_r2914661962
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -30,7 +31,14 @@ stdenv.mkDerivation rec {
>    makeWrapperArgs = [
>      "--set-default"
>      "JAVA_HOME"

I think we should also set JAVA_CMD env: 

```
    "--set-default"
    "JAVA_CMD"
    "$JAVA_HOME/bin/java"
```

it works without, but throws the warning:  `which: no java in (....)`
