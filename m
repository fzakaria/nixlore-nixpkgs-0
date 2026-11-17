From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sping: init at 1.9.0
Date: Tue, 17 Nov 2026 10:34:06 +0000
Message-ID: <589451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589451
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds **sping 1.9.0** to nixpkgs.

 [sping](https://github.com/LambdaBytes/sping) is a CLI tool written in Rust for monitoring connectivity in real time. Besides measuring latency, jitter and packet loss, it provides network context (interface, gateway and WAN) to help identify the origin of connection problems.

 I am the author of the project and I am joining as maintainer of the package.

 The package installs the `sping` executable, its man page and the completions for Bash, Zsh and Fish. It also runs the project's tests during the build.

 On Darwin, two adjustments for the Nix sandbox are included:
 - `ifconfig` from `darwin.network_cmds` is used instead of `/sbin/ifconfig`. (it came out of SuperSandro2000's review)
 - `__darwinAllowLocalNetworking` is enabled to allow the tests with local TCP connections. (sheeeng's nixpkgs-review on aarch64-darwin was green on Oct 19 with these adjustments, on 1.6.0.)

 This contribution is a new attempt after (https://github.com/NixOS/nixpkgs/pull/569222), which was closed without merge.

 As context, sping is also available in Debian testing (1.8.0) and unstable (1.9.0), packaged by me within the Debian Rust team.

 **Validation of v1.9.0:**
 x86_64-linux: nix-build with the sandbox enabled on commit 741cc3dae. The 367 unit tests and 56 E2E tests completed successfully. nixpkgs-review completed the build of the package (1 package built).

 aarch64-darwin: build and tests successful on GitHub's macos-26-arm64 runner, using the same recipe and hashes. 362 unit tests and 53 E2E tests passed. This test used nixpkgs from October 1, 2026 and sandbox = relaxed.

 aarch64-linux: not tested.

 **Use of AI:**
 AI is used for the recipe.
 Claude Code (Claude Opus 5.5) and ChatGPT (GPT-5.6 Sol)
 The code is reviewed by me and the sping binaries from GitHub were tested on different real platforms.

 _This description was translated from Spanish with Claude Code (Claude Opus 5.5); the original is below._

 Original (Spanish)
Este PR incorpora **sping 1.9.0** a nixpkgs.

 [sping](https://github.com/LambdaBytes/sping) es una herramienta CLI escrita en Rust para monitorizar la conectividad en tiempo real. Además de medir latencia, jitter y packet loss, proporciona contexto de red (interfaz, gateway y WAN) para ayudar a identificar el origen de los problemas de conexión.

 Soy el autor del proyecto y me incorporo como maintainer del paquete.

 El paquete instala el ejecutable `sping`, su página man y los autocompletados para Bash, Zsh y Fish. También ejecuta los tests del proyecto durante la compilación.

 En Darwin se incluyen dos ajustes para el sandbox de Nix:
 - Se utiliza `ifconfig` de `darwin.network_cmds` en lugar de `/sbin/ifconfig`. (salió de la revisión de SuperSandro2000)
 - Se habilita `__darwinAllowLocalNetworking` para permitir los tests con conexiones TCP locales. (nixpkgs-review de sheeeng en aarch64-darwin quedó en verde el 19 oct con esos ajustes, en 1.6.0.)

 Esta contribución es un nuevo intento tras (https://github.com/NixOS/nixpkgs/pull/569222), que quedó cerrado sin merge.

 Como contexto, sping también está disponible en Debian testing (1.8.0) y unstable (1.9.0), empaquetado por mí dentro del equipo Rust de Debian.

 **Validación de v1.9.0:**
 x86_64-linux: nix-build con sandbox habilitado sobre el commit 741cc3dae. Los 367 tests unitarios y 56 E2E finalizaron correctamente. nixpkgs-review completó la compilación del paquete (1 package built).

 aarch64-darwin: compilación y tests satisfactorios en el runner macos-26-arm64 de GitHub, utilizando la misma receta y hashes. Pasaron 362 tests unitarios y 53 E2E. Esta prueba utilizó nixpkgs del 1 de octubre de 2026 y sandbox = relaxed.

 aarch64-linux: no probado.

 **Uso de IA:**
 Se utiliza IA para la receta.
 Claude Code (Claude Opus 5.5) y ChatGPT (GPT-5.6 Sol)
 El código está revisado por mí y los binarios de sping de GitHub probados en diferentes plataformas reales.

 ## Things done

 - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
 - [x] Follows the [automation/AI policy].
 - Built on platform:
   - [x] x86_64-linux
   - [ ] aarch64-linux
   - [x] aarch64-darwin
 - Tested, as applicable:
   - [x] Basic functionality of all binary files, usually in `./result/bin/`.
   - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
 - [Nixpkgs Release Notes]
   - [ ] Package update: when the change is major or breaking.
 - [NixOS Release Notes]
   - [ ] Module addition: when adding a new NixOS module.
   - [ ] Module update: when the change is significant.

 [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
 [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
 [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

 [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
 [automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
 [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
 [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
 [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
 [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
 [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
 [Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
 [NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589451
base-commit: 54d9b7579c6e5f2e4f6b93936083e6864c613a90
