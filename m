From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: how to handle 'external' dependencies?
Date: Thu, 16 Oct 2025 20:38:40 +0000
Message-ID: <452721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452721
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppose you have a package like `cosmic-greeter` or `yt-dlp` which must call another program. (Side note: there doesn't seem to be a good term for this, any suggestions?) As I see it, there are ~~four~~ ~~five~~ $n$ ways to handle this:

1. Patch the program source to point the executable name to be run to `lib.getExe your-dependency`
2. Use `makeWrapper --prefix PATH : ${lib.makeBinPath [ your-dependency ]}`
3. Use `makeWrapper --suffix PATH : ${lib.makeBinPath [ your-dependency ]}`
4. Write a NixOS module that adds `your-dependency` to `environment.systemPackages`
5. `buildFHSEnv` -- not discussed in this intro because this issue was created before I remembered this was a thing (probably better to `makeWrapper` in most instances anyway) 
6. `propagatedBuildInputs` -- also not discussed in this intro
7. `resholve` for shell scripts -- "

Each of these has its own advantages and drawbacks. Patching the source can take more work and requires that you override the derivation to modify the `your-dependency` that is used but if anything will improve performance by skipping the PATH lookup. `--prefix` has most of the same effect as patching but is easier to implement, but doesn't skip the PATH lookup and creates a wrapper. `--suffix` will let you install the version of the dependency you want by adding it to the `PATH`, but will still work if it's not present, at the cost of that behavior introducing a potential hard-to-reproduce issue. Using a NixOS module means no change to the derivation has to be made and it avoids rebuilds, but will either make changing `your-dependency` much harder (if there is no option), or will require the addition of an additional option to modify `your-dependency`, and the package will not work on non-NixOS without manually installing `your-dependency`.

There doesn't seem to be an obvious best choice, but I feel like we should probably standardize on one for the sake of consistency.

---

Insert the standard react 👍 to prioritize stuff boilerplate here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452721
