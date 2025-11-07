From: "stephsi" <stephsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/printing: Cant print any documents because of cfFilterChain: ghostscript (PID XXXXX) exited with no errors
Date: Fri, 07 Nov 2025 16:50:41 +0000
Message-ID: <459513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459513
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have a Samsung SCX-3200 Series printer that worked without much hassle.
After some time and some system updates, it stopped working. As I rarely used it, I can't really recall the exact time when it stopped working.

After installing splix as an additional driver, the printer got recognized correctly again.

Unfortunately, when I try to print something, I always get the same error message.

`cfFilterChain: ghostscript (PID XXXXX) exited with no errors.`

https://github.com/user-attachments/assets/560ea8f4-5c88-4a53-9348-3fbed55edfea

**As the printer is correctly recognized, I would assume the error message is general and not specific to the printer itself.
That's why I opened an issue for the nixos printing module.**

The full printing config
```
  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = [ pkgs.splix ];
    logLevel = "debug";
  };
```
Also added samsung-unified-linux-driver to drivers, but did not change anything.

### Steps to reproduce

1. Enable `services.printing` with the corresponding driver for Samsung printers
2. Configure Printer through Web UI or System Settings such that Make/Model und Connection are correctly set up
3. Try to print any pdf

### Expected behaviour

The printer, that was correctly recognized by CUPS, prints the page

### Screenshots

_No response_

### Relevant log output
```console
Relevant output by `journalctl --follow --unit=cups`

Nov 07 17:44:57 XXXX cupsd[44889]: [Job 30] Started filter /nix/store/ss2hq8gxxg2vc9ajcm6wwcb6lqkp4imz-cups-progs/lib/cups/filter/universal (PID 46134)
Nov 07 17:44:57 XXXX cupsd[44889]: [Job 30] Started filter /nix/store/ss2hq8gxxg2vc9ajcm6wwcb6lqkp4imz-cups-progs/lib/cups/filter/rastertoqpdl (PID 46135)
Nov 07 17:44:57 XXXX cupsd[44889]: [Job 30] Started backend /nix/store/ss2hq8gxxg2vc9ajcm6wwcb6lqkp4imz-cups-progs/lib/cups/backend/usb (PID 46136)
Nov 07 17:44:57 XXXX cupsd[44889]: REQUEST localhost - - "POST /printers/SCX-3200_Series HTTP/1.1" 200 450363 Send-Document successful-ok
```
```console
Even more output by `journalctl --follow --unit=cups` on another try

Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] cfFilterGhostscript: Ghostscript (PID 94814) exited with no errors.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] cfFilterGhostscript: Logging (PID 94815) exited with no errors.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] cfFilterChain: ghostscript completed with status 0.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] cfFilterChain: ghostscript (PID 94809) exited with no errors.
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdMarkDirty(---J-)
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Printing jobs and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Set job-printer-state-message to "cfFilterChain: ghostscript (PID 94809) exited with no errors.", current level=INFO
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdMarkDirty(----S)
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Printing jobs and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdMarkDirty(----S)
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Printing jobs and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] JobProgress
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] PrinterStateChanged
Nov 08 09:35:32 XXXXX cupsd[90750]: [Notifier] state=3
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] POST / HTTP/1.1
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Active clients, printing jobs, and dirty files", busy="Printing jobs and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Read: status=200, state=6
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] No authentication data provided.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] 2.0 Get-Jobs 25
Nov 08 09:35:32 XXXXX cupsd[90750]: Get-Jobs ipp://XXXXX@localhost:631/printers/
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Returning IPP successful-ok for Get-Jobs (ipp://XXXXX@localhost:631/printers/) from localhost.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Content-Length: 587
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] cupsdSendHeader: code=200, type="application/ipp", auth_type=0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] con->http=0x55752b981150
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] cupsdWriteClient error=0, used=0, state=HTTP_STATE_POST_SEND, data_encoding=HTTP_ENCODING_LENGTH, data_remaining=587, response=0x55752b9a51c0(IPP_STATE_DATA), pipe_pid=0, file=-1
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Writing IPP response, ipp_state=IPP_STATE_DATA, old wused=0, new wused=0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] bytes=0, http_state=0, data_remaining=587
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Flushing write buffer.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] New state is HTTP_STATE_WAITING
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Waiting for request.
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Active clients, printing jobs, and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] POST / HTTP/1.1
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Active clients, printing jobs, and dirty files", busy="Printing jobs and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Read: status=200, state=6
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] No authentication data provided.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] 2.0 Get-Printer-Attributes 26
Nov 08 09:35:32 XXXXX cupsd[90750]: Get-Printer-Attributes ipp://XXXXX@localhost:631/printers/SCX-3200-Series
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Returning IPP successful-ok for Get-Printer-Attributes (ipp://XXXXX@localhost:631/printers/SCX-3200-Series) from localhost.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Content-Length: 608
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] cupsdSendHeader: code=200, type="application/ipp", auth_type=0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] con->http=0x55752b981150
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] cupsdWriteClient error=0, used=0, state=HTTP_STATE_POST_SEND, data_encoding=HTTP_ENCODING_LENGTH, data_remaining=608, response=0x55752b9b1e50(IPP_STATE_DATA), pipe_pid=0, file=-1
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Writing IPP response, ipp_state=IPP_STATE_DATA, old wused=0, new wused=0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] bytes=0, http_state=0, data_remaining=608
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Flushing write buffer.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] New state is HTTP_STATE_WAITING
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 153] Waiting for request.
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Active clients, printing jobs, and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] SpliX No more pages
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] SpliX Compression thread: work done. See ya
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] PID 94799 (/nix/store/l4kvhzg8ar1r7s57icpyfryvrzrh0j0r-cups-progs/lib/cups/filter/universal) exited with no errors.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] POST / HTTP/1.1
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Active clients, printing jobs, and dirty files", busy="Printing jobs and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] Read: status=200, state=6
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] No authentication data provided.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] 2.0 Get-Printer-Attributes 16
Nov 08 09:35:32 XXXXX cupsd[90750]: Get-Printer-Attributes ipp://XXXXX@localhost:631/printers/SCX-3200-Series
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] Returning IPP successful-ok for Get-Printer-Attributes (ipp://XXXXX@localhost:631/printers/SCX-3200-Series) from localhost.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] Content-Length: 608
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] cupsdSendHeader: code=200, type="application/ipp", auth_type=0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] con->http=0x55752ba51ed0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] cupsdWriteClient error=0, used=0, state=HTTP_STATE_POST_SEND, data_encoding=HTTP_ENCODING_LENGTH, data_remaining=608, response=0x55752b9e0f50(IPP_STATE_DATA), pipe_pid=0, file=-1
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] Writing IPP response, ipp_state=IPP_STATE_DATA, old wused=0, new wused=0
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] bytes=0, http_state=0, data_remaining=608
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] Flushing write buffer.
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] New state is HTTP_STATE_WAITING
Nov 08 09:35:32 XXXXX cupsd[90750]: [Client 163] Waiting for request.
Nov 08 09:35:32 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Active clients, printing jobs, and dirty files"
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] SpliX Page 1 has been compressed and is ready for rendering
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] SpliX Compression thread: work done. See ya
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Wrote 8192 bytes of print data...
Nov 08 09:35:32 XXXXX cupsd[90750]: [Job 43] Read 8192 bytes of print data...
Nov 08 09:35:33 XXXXX cupsd[90750]: Expiring subscriptions...
Nov 08 09:35:42 XXXXX cupsd[90750]: Saving job.cache...
Nov 08 09:35:42 XXXXX cupsd[90750]: Saving subscriptions.conf...
Nov 08 09:35:42 XXXXX cupsd[90750]: cupsdSetBusyState: newbusy="Printing jobs", busy="Printing jobs and dirty files"
Nov 08 09:35:42 XXXXX cupsd[90750]: Expiring subscriptions...

```
In the second log sample, you see that ghostscript does not produce much more output with regards to the error message and that, at the end, splix seems file and read and write some bytes of print data.

### Additional context

Cups Web UI Information about the configured printer:
```
Description:	Samsung SCX-3200 Series
Location:	
Driver:	Samsung SCX-3200, 2.0.0 (grayscale)
Connection:	usb://Samsung/SCX-3200%20Series?serial=Z509BFEZ800510P&interface=1
Defaults:	job-sheets=none, none media=na_letter_8.5x11in sides=one-sided
```
I also searched for the error message outside the nix context. Mainly users resorted to Airprint or some other driverless
setup, so the actual issue was not really resolved.  My printer unfortunately does not support this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251026.78e34d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6dvf3k09y1gs9h4sisybvyqdxcyri8xb-source`

### Notify maintainers

@matthewbauer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459513
