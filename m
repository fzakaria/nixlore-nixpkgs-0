From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nrfutil: ble-sniffer cannot bootstrap wireshark plugin
Date: Tue, 26 May 2026 20:34:02 +0000
Message-ID: <519241.c4548571498@nixpkgs.nixlore.dev>
In-Reply-To: <519241@nixpkgs.nixlore.dev>
References: <519241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519241#issuecomment-4548571498
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going down the *getting bootstrap command working* route & made progress
```
> ᴗ < export NRFUTIL_BLE_SNIFFER_SNIFFER_FW_LOCATION_OVERRIDE=/nix/store/w99rc0dis7wcl644rb5r44fslj4x210m-nrfutil-8.1.1/share/nrfutil-ble-sniffer/firmware

> ᴗ < nrfutil ble-sniffer bootstrap
Bootstrapping ble-sniffer...
Error: Failed to find any wireshark installation in default location /usr/bin/wireshark.

•`ᴖ´• 
```
so `''--set NRFUTIL_BLE_SNIFFER_SNIFFER_FW_LOCATION_OVERRIDE "$out"/share/nrfutil-ble-sniffer/firmware''`

## edit:
looks like it wants the Wireshark version in order to decide where to place the files.
> Changed `bootstrap` to locate the extcap directory in `$HOME/.local/lib/wireshark/extcap` for Wireshark versions 4.2 and newer on Unix. For versions prior to v3.2, `bootstrap` will still be using `$HOME/.config/wireshark/extcap`.
https://docs.nordicsemi.com/bundle/nrfutil/page/nrfutil-ble-sniffer/CHANGELOG.html#d17e220

I found a couple of envvar-looking strings in the binary, but I wasn't able to get them to change the error.
`export EXTCAP_DIR=/home/merikei/.local/lib/wireshark/extcap`
`export WIRESHARK_VERSION_FORMAT=4.2`

the `--extcap-dir` option (documented in `--help`) does something, but also seems to tell it to ignore the
`''--set NRFUTIL_BLE_SNIFFER_SHIM_BIN_ENV "$out"/lib/nrfutil-ble-sniffer/wireshark-shim''`
`''--set NRFUTIL_BLE_SNIFFER_HCI_SHIM_BIN_ENV "$out"/lib/nrfutil-ble-sniffer/wireshark-hci-shim''`
lines from nixpkgs
```
> ᴗ < nrfutil ble-sniffer bootstrap --extcap-dir /home/merikei/.local/lib/wireshark/extcap
Bootstrapping ble-sniffer...
Error: Failed to copy from /home/merikei/.nrfutil/lib/nrfutil-ble-sniffer/wireshark-shim to /home/merikei/.local/lib/wireshark/extcap/nrfutil-ble-sniffer-shim

Caused by:
    No such file or directory (os error 2)

•`ᴖ´•
```
