From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 16:16:46 +0000
Message-ID: <487711.r3785820903@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#pullrequestreview-3785820903
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An important thing to note is that packaging on Darwin is very different from what we do on Linux.

The official packaging process copies the specified electron-dist files where they belong and then put the built `.asar` file into a resource directory.

On Linux, we get rid of most of the copied electron-dist files, and then run the `.asar` file via the original electron using a wrapper script in `$out/bin`.
This means that the electron app thinks it's not actually packaged, hence the `ELECTRON_FORCE_IS_PACKAGED` usages.

Also, there are certain electron "fuses" that can be triggered when building an electron app, but these get discarded, since we're using the original electron binary. We have not really cared about this and I don't know of any actual breakages caused by the discarding of fuses.

On Darwin, we just directly use the `.app` bundle that is generated, which has the copied electron inside. This is much closer to how the official packaging process goes.

---

This PR helps with packaging on Linux, yes, which is cool, but since there have not been many attempts to figure out an optimal way to package on Darwin, I don't know how this hook could support Darwin.

---

For the record: another reason why we're replacing the copied electron on Linux is because electron-dist contains the unwrapped electron, which doesn't contain [the flags set in the wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/electron/wrapper.nix)

On Darwin, there is no extra wrapping, so we can use electron-dist directly if we want to (like we're doing it currently).
