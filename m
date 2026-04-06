From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Mon, 06 Apr 2026 21:07:39 +0000
Message-ID: <507371.r4064541414@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#pullrequestreview-4064541414
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if `JAVA_HOME` is an older version of Java, say java 8? Older than antlr was compiled with? I'd almost encourage users to override the `jre` given with their later one, if that works. Does the following work for your use case?

```nix
antlr.override {
    jre = jre25;
}
```

I'm honestly just hesitant to make some script rely on the local environment for it to run, it just seems wrong in nixpkgs.
