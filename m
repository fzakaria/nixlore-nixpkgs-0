From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: add man output
Date: Tue, 11 Nov 2025 23:15:20 +0000
Message-ID: <460510.r3450515977@nixpkgs.nixlore.dev>
In-Reply-To: <460510@nixpkgs.nixlore.dev>
References: <460510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460510#pullrequestreview-3450515977
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested the functionality of `timeshift`, the fully-wrapped Timeshift package. All the following works:
* Enter the Nix shell with `nix shell -L github:NixOS/nixpkgs/refs/pull/460510/head#timeshift`.
* Show the man pages of both `timeshift` and `timeshift-gtk`.
* Test command `timeshift`, the CLI of Timeshift.
  * Invoke `timeshift` alone prints the help message.
* Test command `timeshift-launcher`, which launches `timeshift-gtk` with privilege requesting dialogue. `timeshift-gtk` is the GUI of Timeshift.
  * Invoke `timeshift-launcher` as an unprivileged user and see the password dialogue.
  * Type my user password and see the Timeshift setup wizard.
    * This step would fail if some of the runtime dependencies were missing.
    * If `/etc/timeshift/timeshift.json` exists, it will enter the GUI window directly without going through the wizard.
  * Walk through the setup wizard, see the CLI log message showing the creation of `/etc/timeshift/timeshift.json` and `/etc/cron.d/timeshift-hourly`, and see the GUI window.
  * See the GUI window with icons on the buttons, and buttons like log viewing functions by opening the file manager.
    * Icon loss would indicate GTK wrapping issues.

I didn't test snapshot creation due to limited disk space. Nevertheless, it should keep working after this change.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
