From: "ndgigliotti" <ndgigliotti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/systemd-boot: add install-time unified kernel images
Date: Tue, 06 Oct 2026 02:53:39 +0000
Message-ID: <570723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570723
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add install-time UKIs to the existing systemd-boot builder:
```nix
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.uki.enable = true;
}
```
The builder assembles each generation's bootspec payload with upstream systemd-stub and ukify, including runtime initrd secrets and extra archives. Generation selection, specialisations and boot counting remain supported. UKIs are opt-in.

Related to [#413077](https://github.com/NixOS/nixpkgs/issues/413077). This complements the prebuilt-UKI proposal in [#413434](https://github.com/NixOS/nixpkgs/pull/413434) by assembling at installation time; thanks to Prince213 and valpackett for that work.
```mermaid
flowchart TD
    A["Bootspec payload"] --> C["Assemble UKI"]
    B["Runtime secrets<br/>and extra initrds"] --> C
    C --> D["Sign when configured"]
    D --> E["Verify staged images"]
    E --> F["Check boot space"]
    F --> G["Publish images"]
    G --> H["Publish entries and default"]
    H --> I["Prune stale boot files"]

    classDef base fill:#282A36,stroke:#6272A4,color:#F8F8F2,stroke-width:1px;
    classDef act fill:#282A36,stroke:#8BE9FD,color:#F8F8F2,stroke-width:2px;
    classDef pass fill:#282A36,stroke:#50FA7B,color:#F8F8F2,stroke-width:2px;
    class A,B,I base;
    class C,D,E,F act;
    class G,H pass;
```
Optional signing uses paired runtime paths:
```nix
{
  boot.loader.systemd-boot.uki = {
    enable = true;
    privateKey = "/var/lib/secureboot/db.key";
    certificate = "/var/lib/secureboot/db.pem";
  };
}
```
The key stays outside the Nix store with root-only access. Signed mode requires matching, signed normal/fallback systemd-boot managers provisioned separately. It verifies and preserves those managers; manager upgrades, firmware registration, key enrollment and TPM policy remain external. It skips `bootctl install/update`.

Signed extra initrds use each generation's `extraFiles` Nix store sources; keep private inputs in `boot.initrd.secrets`. Unsigned runtime archives can use `extraPrepareCommands` before assembly; `extraInstallCommands` retains its after-menu timing. Paths are relative to XBOOTLDR when configured, otherwise the ESP. Hook writes are outside a rollback guarantee.

Missing default-generation secrets are fatal. Retained generations can reuse verified installed initrds; signed migration never signs unauthenticated legacy tails. Without usable retained inputs, non-default generations receive a pristine initrd and a warning. Restore historical secret inputs before disabling UKIs or using older installers.

Please review the install-time API, retained-secret handling and manager-servicing boundaries. This does not consume `boot.uki` settings/prebuilt UKIs or guarantee recovery from power loss.

## Validation

Seven x86_64 NixOS VM checks passed: ESP/XBOOTLDR UKIs with and without Secure Boot, extra-initrd UKI/legacy, and legacy systemd-boot. Actual guest boots cover migration, update, rollback, specialisation, signing-mode changes, legacy opt-out/restoration, limited rollback and pruning. Tests also cover retired secrets, archive tampering, corruption, signing/manager mismatches and insufficient space. Keys are disposable fixtures.

Typing, option assertions, PE/order/race/source/rollback fixtures and repository formatting passed. Final Python formatting has identical AST to the VM-tested source. Other architecture boots, `nixpkgs-review` and physical deployment remain untested.

## Things done

- [x] Built and boot-tested on x86_64-linux; seven relevant VM checks passed.
- [x] Tests registered, including systemd `passthru.tests`.
- [x] Module options and release notes documented.
- [x] Automation disclosed in the description and commit trailers.
- [ ] Responsible human completes full self-review before marking ready for merge.

Codex (`gpt-6.1-sol`) assisted with code, tests, verification and PR text. Claude Code (`claude-opus-5[1m]`, then verified `claude-opus-5-5`) performed built-in `/code-review` at xhigh and informed the fixes. The [AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) permits incomplete full self-review for drafts; human accountability and contribution rights under [COPYING](https://github.com/NixOS/nixpkgs/blob/master/COPYING) still apply.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570723
base-commit: d9cdc029d9057be95a51366c4788a2e9c9ea3e40
