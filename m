From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle: does not respect JAVA_HOME
Date: Tue, 18 Nov 2025 08:00:26 +0000
Message-ID: <453296.c3546033010@nixpkgs.nixlore.dev>
In-Reply-To: <453296@nixpkgs.nixlore.dev>
References: <453296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453296#issuecomment-3546033010
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is something we want to support. We deliberately create a wrapper around Gradle that fixes the Java version used to execute Gradle. If you want to run Gradle with a different Java version you can set up an overlay:

```nix
final: prev: {
  gradle = prev.gradle.override { java = prev.jdk24; }
}
```

If you want to compile your Java code with a different Java version than the one that is used to run Gradle, you don't need to modify JAVA_HOME for this. Instead you should use the [toolchains feature](https://docs.gradle.org/current/userguide/toolchains.html) and configure additional toolchains using the `javaToolchains` parameter in an overlay with an override as shown above.
