From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Tue, 06 Oct 2026 15:38:15 +0000
Message-ID: <565558.rc4197340829@nixpkgs.nixlore.dev>
In-Reply-To: <565558.patch.64a972151ba0@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev> <565558.patch.64a972151ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#discussion_r4197340829
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix

One (granted, implicit) convention we have in other packages is to document a reason (doesn't need to be an essay, something like `# requires suid` is absolutely sufficient).

Would be appreciated if we could track this in here as well since it's not immediately obvious why e.g. tst-strsignal is incompatible with the sandbox and when revisiting this in the future, I'd like to not have people repeat research you already did.

So what I'm thinking of is roughly something like

```nix
''
  installCheckFlagsArray+=(
    "tests-unsupported += ${builtins.concatStringsSep " " [
      # requires suid
      "tst-setuid3"
      "another-test-that-needs-suid"
      # requires network access
      "..."
    ]}"
  )
''
```

That being said, is there any reason you're not using `installCheckFlags` from within Nix? I'm not seeing any obvious reasons against it and with the general shift towards structured attrs this is to my knowledge a style of declaring lists that's slowly being phased out, no?
