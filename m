From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: built binaries are not PIEs
Date: Mon, 02 Nov 2026 10:33:36 +0000
Message-ID: <582185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582185
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries being a Position Independent Executable (PIE) means that they can use Address-Space Layout Randomization (ASLR), a security measure which most of Nixpkgs currently uses. Unfortunately, Go is an outlier here, and Go packages currently aren't PIE. Let's fix that!

Relevant background:
- #344325 -- an ancient attempt at PIE. Demonstrates the generic /lib interpreter issue that has been described elsewhere, but also for native outputs? Has [this useful link](https://groups.google.com/g/golang-nuts/c/cXhRsmNsMwo) on how PIE isn't super critical in non-CGO packages. Was also based on `buildGoModule`, but with less nuance in selection.
- #442965 -- enabled building Go packages with PIE by default
- #456953 -- the above change broke static loading
- #449995 -- scope of default PIE was narrowed, because Go's autodetection wasn't fully accurate (maybe worth an upstream report if still relevant?)
- #458867 -- scope of default PIE was further narrowed, to ensure that `CGO_ENABLED` still results in fully static binaries.
  - In this PR that was done by setting `buildmode=exe` and still using Go's internal linker; this disables PIE.
- #461615 -- default PIE was reverted for breaking out-of-tree users; both with statically-loaded outputs, and with the -race flag.

This blog post I found covers the topic and seems useful. I'm not sure if it has already been considered and rejected for whatever reason though. https://gaultier.github.io/blog/build-pie-executables-with-pie.html. TLDR:
- Enabling PIE with Go's internal linker causes static linking/dynamic loading (binary is statically linked but has a dependency on an interpreter).
- The secret is to always link externally and use `-extldflags "--static-pie"`; this gives static linking and static loading

Related upstream info:
- https://github.com/golang/go/issues/75868 -- this issue suggests that maybe `-race` can be allowed with PIE again (no response from team)
- https://github.com/golang/go/issues/26492 -- the proposed `-static` flag would disallow compiling with it and PIE

There might be additional context around this in Nixpkgs or upstream that I haven't found while researching the subject; additions are welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582185
