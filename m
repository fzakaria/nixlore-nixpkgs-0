From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-render-docs: anchor links do not provide meaningful link text
Date: Sun, 23 Nov 2025 11:57:26 +0000
Message-ID: <464243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464243
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The [Nixpkgs Reference Manual](https://nixos.org/manual/nixpkgs/stable/) and the [NixOS Manual](https://nixos.org/manual/nixos/stable/) provide anchor links as an icon that appears upon focus right next to each heading. However, the alt-text of the anchor icons are all `"Anchor"`, causing the screen reader to announce only "'Anchor' link, heading <heading level>" during keyboard navigation (using the `Tab` key), which is confusing and not meaningful to screen-reader users.

## Steps to reproduce

1. (Optional) Install and turn on the screen reader.
   - For Linux users, use Orca:
     - The GNOME desktop environment has Orca pre-installed. Turn it on or off with the shortcut key `Alt``Super``s`.
     - For other desktop environments:
       1. Make sure that the `org.a11y.Bus` service is available. If you are using NixOS, set `{ services.gnome.at-spi2-core.enable = true; }`.
       2. Run Orca: `nix run https://github.com/NixOS/nixpkgs/nixos-25.05#orca`
     - Orca doesn't play well with input methods mapping to non-QWERTY keyboard layouts.
     - The Orca Modifier key defaults to `Insert` under Desktop mode. To use the `CapsLock` key, switch to the Laptop mode in the Screen Reader Preferences dialogue by `Orca Modifier``Space` or by running `orca --setup`.
   - For MacOSX users, use VoiceOver according to Apple's [VoiceOver User Guide](https://support.apple.com/guide/voiceover/get-started-vo4be8816d70/10/mac/26). Turn it on by pressing `Command``F5`
   - For Windows users:
     - Install NVDA ([NonVisual Desktop Access](https://www.nvaccess.org/download/)) from their website, by `winget --id=NVAccess.NVDA` or by `choco install nvda`.
     - For the ease of life, include `CapsLock` as an NVDA Key by checking the checkbox in the start-up dialogue.
2. Visit the [Nixpkgs Reference Manual](https://nixos.org/manual/nixpkgs/stable/) with Mozilla Firefox or Chromium.
3. Press `Tab`. The first focuseable item (the "Next" link) should now be focused. The focus indicator should show up around the link even without a screen reader, and the screen reader should announce it.
   - If you are using Orca, wait a few seconds until you hear the announcement.
4. Navigate to the following focuseable items by pressing `Tab`. You'll enter the Table of Contents. The first item is the "Preference" link.
5. Visit the "Preference" link by pressing `Enter`.
6. Press `Tab` to navigate to the first focuseable item. The Anchor icon will show up, and the screen reader will announce "'Anchor' link, heading one." (Here is the the issue.)
7. Press `Super``F10` to open the context menu at the Anchor link. This is equivalent to what mouse users' right-clicking on the same item.
8. Press the `Up` key to navigate to the last item on the manual, which is "Inspect". Press `Enter` to activate.
9. The corresponding line of HTML will show up in the developer tool window, and the Screen Reader should announce it. It is an `<a>` element, and one of its property is `aria-label="Anchor"`. (Here is the issue.)
10. Press `Ctrl``Shift``i` to leave the developer tool.
11. Press `Ctrl``w` to close the browser tab.
12. (Optional) Turn off the screen reader.
    - Turn off Orca: Press `Super``Alt``S`
    - Turn off VoiceOver on MacOSX: `Command``F5`
    - Turn off NVDA: `NVDA``Q`

## Expected behavior

There should be link text for each anchor link.

One possible solution is to make the whole heading part of the anchor link, the way mdBook does for the [Nix Reference Manual](https://nix.dev/manual/nix/2.32/nix-2.32.html).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464243
