From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: move env variable into env for structuredAttrs
Date: Tue, 26 May 2026 04:31:23 +0000
Message-ID: <524042.r4360573703@nixpkgs.nixlore.dev>
In-Reply-To: <524042@nixpkgs.nixlore.dev>
References: <524042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524042#pullrequestreview-4360573703
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails for me with

```
error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `CPPFLAGS` attribute is of type list.
```

I believe the idiomatic way is 

```
env.CPPFLAGS = lib.optionalString useLLVMLibcxx "-stdlib=libc++";
```

As an aside, I guess the new `env.` method removes the ability to pass a list which gets automatically joined with spaces?
