From: "MATE-linux" <MATE-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Mon, 20 Jul 2026 16:00:56 +0000
Message-ID: <543540.c5024321976@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#issuecomment-5024321976
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uzlkav, thank you for the review! I have addressed all the points you raised:

1. **Switched to `finalAttrs`** instead of `rec` – the package now follows the modern nixpkgs style.

2. **Kept `installPhase`** for the `flutter_webrtc` custom builder. I initially removed it based on your suggestion, but it turned out that `flutter.buildApplication` does **not** provide a default `installPhase` for custom source builders. Without an explicit `installPhase`, the build fails with `failed to produce output path`. So I restored it.

3. **Renamed the binary** to `extera-next` (using `mv` in `postInstall`) so that it matches `mainProgram` and the `.desktop` file. Now the command `extera-next` works as expected.

4. **Removed unnecessary `inherit` statements** – `pubspecLock` and other variables are no longer added as attributes of the derivation set. They remain only in scope where needed.

5. **Properly split `nativeBuildInputs` and `buildInputs`** to work with `strictDeps = true` – the build now passes cleanly.

6. **Left `__structuredAttrs` commented out** with an explanation: `flutter.buildApplication` does not support it, and enabling it causes the build to fail with `ln: failed to create symbolic link 'pubspec.lock' -> '': No such file or directory`.

7. **Web support is currently disabled** (commented out) because it requires additional dependencies (`vodozemac-wasm`). I plan to add it later in a separate PR once the necessary infrastructure is ready.

Everything builds and runs correctly now. Please let me know if you have any further feedback – I'm happy to adjust.
