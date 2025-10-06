From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `llama-swap` on `x86_64-darwin` (failing test)
Date: Mon, 06 Oct 2025 20:24:39 +0000
Message-ID: <449171.c3373916908@nixpkgs.nixlore.dev>
In-Reply-To: <449171@nixpkgs.nixlore.dev>
References: <449171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449171#issuecomment-3373916908
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(from <https://github.com/mostlygeek/llama-swap/issues/320#issuecomment-3371631980>)
> I'll adjust our build to skip that test but it'll be worth conforming that it works properly on x86_64-darwin when ran "for real".

For what it's worth, I've been building it with:
```nix
llama-swap.overrideAttrs {
    doCheck = false;
}
```
and the resulting binary has been working okay for me so far.

(I also tried building v163 with the tests enabled:
```nix
llama-swap.overrideAttrs (old: {
    version = "163";
    src = old.src.override {
        hash = "sha256-PHWfnAMnxB5vBzvkNxWgCNUWd174K44GT0PLU/I8EJ0=";
    };
    passthru = (old.passthru or {}) // {
        npmDepsHash = "sha256-F6izMZY4554M6PqPYjKcjNol3A6BZHHYA0CIcNrU5JA=";
    };
})
```
but it still encounters the same error.)
