From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Fri, 18 Sep 2026 15:36:14 +0000
Message-ID: <563623.rc4048198556@nixpkgs.nixlore.dev>
In-Reply-To: <563623.rc4032519661@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev> <563623.rc4032519661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#discussion_r4048198556
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/ghidra-12.1.3.patch b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/ghidra-12.1.3.patch
> @@ -0,0 +1,32 @@
> [...]
> ++        @Override
> ++        public boolean canExportDomainObject(Class<? extends DomainObject> domainObjectClass) {
> ++                return Program.class.isAssignableFrom(domainObjectClass);
> ++        }
> ++
> +
> + 	@Override
> + 	public List<Option> getOptions(DomainObjectService domainObjectService) {

Sorry for late reply, I was taking a break because I had other PRs to maintain.

The patch is needed because `ghidra-delinker-extension`'s `CoffRelocatableObjectExporter` and `ElfRelocatableObjectExporter` do not implement `Exporter.canExportDomainObject(...)`, which is required by the `Exporter` API used when building the extension against Ghidra 12.1.3

Without the patch, it will fail to compile with:

`CoffRelocatableObjectExporter is not abstract and does not override abstract method canExportDomainObject(Class<? extends DomainObject>) in Exporter`

and the same error for `ElfRelocatableObjectExporter`

> **Source:** the `nixpkgs-review` error logs.

The compiler error itself proves that `canExportDomainObject` is **abstract** in the Exporter class of that Ghidra version, that means any **concrete subclass** must implement it.

The patch above add:
```java
@Override
public boolean canExportDomainObject(Class<? extends DomainObject> domainObjectClass) {
    return Program.class.isAssignableFrom(domainObjectClass);
}
```
to both exporters (Elf and Coff). Since they only operate on `Program` objects, this correctly declares support for `Program` and its subclasses.

(If my explanation still doesn't make sense, reading [this](https://www.geeksforgeeks.org/java/difference-between-abstract-class-and-concrete-class-in-java/) might help!)

So yeah, the extension simply hasn’t been updated for the newest Ghidra API yet, I do agree it’s better fixed upstream rather than in nixpkgs. However, I’m not able to be on GitHub for a while (around a week or two), so I can’t open an upstream issue or PR right now! So, if you or anyone else wants to open an issue in the meantime, please feel free, I’ll probably submit the PR upstream as soon as I’m back.
