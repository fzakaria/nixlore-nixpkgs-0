From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: naming of lambda arguments to `override*` functions in nixpkgs
Date: Wed, 18 Feb 2026 00:33:35 +0000
Message-ID: <491559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491559
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# nixpkgs manual

in the nixos manual the arguments to `overrideAttrs` are described as `finalAttrs` and `previousAttrs`

> ## `<pkg>.overrideAttrs`
> [...]
>
> ```
> {
>   helloBar = pkgs.hello.overrideAttrs (
>    finalAttrs: previousAttrs: { pname = previousAttrs.pname + "-bar"; }
>   );
> }
>```
> [...]
>
> The argument previousAttrs is conventionally used to refer to the attr set originally passed to stdenv.mkDerivation.
>
> The argument finalAttrs refers to the final attributes passed to mkDerivation, plus the finalPackage attribute which is equal to the result of mkDerivation or subsequent overrideAttrs calls.
>
> If only a one-argument function is written, the argument has the meaning of previousAttrs.
>
> Function arguments can be omitted entirely if there is no need to access previousAttrs or finalAttrs.

# situation in nixpkgs

in nixpkgs the naming differs, some of which are clearly wrong:
```commandline
$ set regex '(overrideAttrs[ \n]*\(([ \n]*[^: ]*:)+ (rec )?\{)'; rg -oU --no-filename $regex | sd $regex '$1|' | tr -d \n | tr '|' \n | sd -F 'rec {' '{' | sd ' +' ' ' | sd ' *\( *' ' (' | sort | uniq -c | sort -n
      1 overrideAttrs (_: _: {
      1 overrideAttrs (final: _: {
      1 overrideAttrs (final: {
      1 overrideAttrs (finalAttrs: o: {
      1 overrideAttrs (_finalAttrs: prevAttrs: {
      1 overrideAttrs (finalSwi-prologAttrs: previousAttrs: {
      1 overrideAttrs (newAttrs: oldAttrs: {
      1 overrideAttrs (newSelf: super: {
      1 overrideAttrs (_old: {
      1 overrideAttrs (oldAttr: {
      1 overrideAttrs (oldFailed: {
      1 overrideAttrs (oldPolylux: {
      1 overrideAttrs (p: {
      1 overrideAttrs (_prev: {
      1 overrideAttrs (prevAttrs': {
      1 overrideAttrs (prev: next: {
      1 overrideAttrs (prevWebapp: {
      1 overrideAttrs (self': super': {
      1 overrideAttrs (self: super: {
      1 overrideAttrs (srcOld: {
      2 overrideAttrs (common: {
      2 overrideAttrs (finalAttrs: {
      2 overrideAttrs (finalAttrs: old: {
      2 overrideAttrs (final: old: {
      2 overrideAttrs (origAttrs: {
      2 overrideAttrs (_: previousAttrs: {
      2 overrideAttrs (_: super: {
      3 overrideAttrs (oa: {
      3 overrideAttrs (oldArgs: {
      3 overrideAttrs (_oldAttrs: {
      3 overrideAttrs (self: {
      4 overrideAttrs (a: {
      4 overrideAttrs (finalAttrs: oldAttrs: {
      4 overrideAttrs (orig: {
      7 overrideAttrs (finalAttrs: _: {
      7 overrideAttrs (final: prev: {
     11 overrideAttrs (self: base: {
     15 overrideAttrs (drv: {
     16 overrideAttrs (finalAttrs: prevAttrs: {
     18 overrideAttrs (o: {
     18 overrideAttrs (prevAttrs: {
     19 overrideAttrs (super: {
     23 overrideAttrs (prev: {
     27 overrideAttrs (previousAttrs: {
     37 overrideAttrs (finalAttrs: previousAttrs: {
     87 overrideAttrs (_: {
     96 overrideAttrs (oldAttrs: {
    215 overrideAttrs (attrs: {
    254 overrideAttrs (old: {
```
# Questions

## Should all references be renamed?

I think there should be a canonical name for these that is used in nixpkgs (except when overrideAttrs calls are nested of course).
If not we should at least rename the obviously wrong (`finalAttrs:`, `self:`, `prev: next:`) and the ambiguous (`attrs:`, `a:`, `o:`, `oa:`, `common:`) references.

## What should the canonical name be?

I think we should either use `finalAttrs: previousAttrs:` (like the manual says) or `finalAttrs: prevAttrs:` (similar to `final: prev:` in overlays).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491559
