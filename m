From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Packaging CUPS v3
Date: Thu, 18 Jun 2026 17:56:22 +0000
Message-ID: <533054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533054
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we discussed in the Security Discussion Matrix CUPS v3 has entered a rather early phase but has been put out by the openprinting team. We have noted many issues with our current implementation of CUPS and would like to try to start the process of packaging the new version. Or at least get some actionable items listed and tracked. This is work I will be starting/tracking and if anyone wants to join on in that would be wonderful

- This is a WIP and I have not finished the full scope of changes additions needed but I have the baseline so far

**Repositories & Links:**
https://github.com/OpenPrinting/libcups
https://github.com/OpenPrinting/cups-commands
https://github.com/OpenPrinting/cups-local
https://github.com/OpenPrinting/cups-sharing
https://github.com/michaelrsweet/pappl
https://github.com/OpenPrinting/ipp-usb
https://openprinting.github.io/cups/cups3.html
**Fork & Packaging Links**
https://github.com/nick-linux8/nixpkgs/tree/cups3
https://github.com/nick-linux8/pappl/tree/patches
https://github.com/nick-linux8/cups-local/tree/patches

**Action Items**
- [x] Package `libcups3`
- [x] Package `cups-local`
- [x] Package `cups-sharing`
- [x] Package `Pappl` - A new Dep in v3
- [x] Package `ipp-usb`
- [x] Build NixOS modules around the new versions and standards
- [x] Running Module test in VM
- [x] Run on personal hardware
- [x] Clean up debugging artifacts in files

**Information**
CUPS v3 completely revolutionizes printing on Linux it eliminates needing separate printer drivers installed on your machine and instead uses the universal IPP protocols built into every printer of the last ~10-12 years so if anyone does have a really old one you will still need the driver but packaged under the new pappl scheme

**Updates**
6/18 All packages have been built successfully, Module has been written with a good baseline for working, and builds cleanly running the test I have added. Now I only need to test on my physical machine and make sure it works as expected. The VM did have DNS issues with avahi for auto discovery but that may just be the VM I will see soon

6/19 Update: DNS issues did show but have been resolved with module edits. Having some issues with how daemon subprocesses are reporting printer availability but detection is working spools appear, so last bug to work through hopefully(It is reporting my printer to last be available over 200 million years ago have to figure out what kind of array is used upstream to see why it's so out of bounds) I will continue this evening.

6/21 Update: I have forked the project and have been making some implementations. I am happy to say I can finally get a data transmission to a printer and it acknowledges it. The last hurdle here really is getting the connection to stop closing prematurely and finishing the job. Seeing as this is over the network, it should be universal. Once I get my machine to handle jobs, I should be ready to add it to Nixpkgs (alongside our current one since it really isn't perfectly ready yet) and contribute upstream.

7/1 Update: After days of capturing packets in wireshark I found the solution to the previous problems and have fixed them printing running locally has been fully successful with multiple document types and header args. I am now working with this running entirely through the NixOS module I have made and am working through a few sandbox issues and A few daemon segfaults due to behavior running via system socket and not in another terminal

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533054
