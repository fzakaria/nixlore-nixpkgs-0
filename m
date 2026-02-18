From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming of lambda arguments to `override*` functions in nixpkgs
Date: Wed, 18 Feb 2026 01:00:54 +0000
Message-ID: <491559.c3917883945@nixpkgs.nixlore.dev>
In-Reply-To: <491559@nixpkgs.nixlore.dev>
References: <491559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491559#issuecomment-3917883945
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `.override`

```commandline
$ set regex '(override[ \n]*\(([ \n]*[^: ]*:)+ (rec )?\{)'; rg -oU --no-filename $regex | sd $regex '$1|' | tr -d \n | tr '|' \n | sd -F 'rec {' '{' | sd ' +'
 ' ' | sd ' *\( *' ' (' | sort | uniq -c | sort -n
      1 override (attrs: {
      1 override (hpArgs: {
      1 override (_old: {
      1 override (originalArgs: {
      1 override (previous: {
      2 override (drv: {
      2 override (oldAttrs: {
      2 override (prevAttrs: {
      3 override (oldArgs: {
      4 override (previousArgs: {
      5 override (_: {
      5 override (args: {
      5 override (prevArgs: {
      9 override (prev: {
     34 override (old: {
```

seems ok mostly
`attrs:`, `drv:` and `{original,prev,old}Attrs:` are a bit ambiguous for `.override`

## `overrrideDerivation` shouldn't be used in nixpkgs, however:
```cmdline
$ set regex '(overrideDerivation[ \n]*\(([ \n]*[^: ]*:)+ (rec )?\{)'; rg -oU --no-filename $regex | sd $regex '$1|' | tr -d \n | tr '|' \n | sd -F 'rec {' '{' | sd ' +' ' ' | sd ' *\( *' ' (' | sort | uniq -c | sort -n
      1 overrideDerivation (old: {
      1 overrideDerivation (p: {
      4 overrideDerivation (oldAttrs: {
```

only one of them is docs

## other `override*` Functions

```
$ set regex '(override[A-Za-z0-9]+Attrs[ \n]*\(([ \n]*[^: ]*:)+ (rec )?\{)'; rg -oU --no-filename $regex | sd $regex '$1|' | tr -d \n | tr '|' \n | sd -F 'rec {' '{' | sd ' +' ' ' | sd ' *\( *' ' (' | sort | uniq -c | sort -n
      1 overrideMavenAttrs (old: {
      1 overridePythonAttrs (o: {
      1 overridePythonAttrs (origAttrs: {
      1 overridePythonAttrs (previousAttrs: {
      2 overrideLispAttrs (oldAttrs: {
      2 overrideModAttrs (finalModAttrs: previousModAttrs: {
      2 overridePythonAttrs (prevAttrs: {
      3 overrideLispAttrs (old: {
      5 overridePythonAttrs (prev: {
      6 overridePythonAttrs (attrs: {
     19 overridePythonAttrs (previousPythonAttrs: {
     30 overridePythonAttrs (_: {
     43 overridePythonAttrs (old: {
     58 overridePythonAttrs (oldAttrs: {
     90 overrideLispAttrs (o: {
```
