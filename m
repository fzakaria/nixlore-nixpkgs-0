From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 14:56:11 +0000
Message-ID: <583203.c6633881944@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6633881944
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good afternoon,

I have started being hit by 4-way handshake failed today, but from
journalctl it is clear that my certificate is being rejected;
```
Nov 04 14:16:07 probook kernel: wlan0: authenticate with 
f0:d0:18:4a:6d:d1 (local address=2a:62:b2:24:27:48)
Nov 04 14:16:07 probook kernel: wlan0: send auth to f0:d0:18:4a:6d:d1 
(try 1/3)
Nov 04 14:16:07 probook kernel: wlan0: authenticated
Nov 04 14:16:07 probook kernel: wlan0: associate with f0:d0:18:4a:6d:d1 
(try 1/3)
Nov 04 14:16:07 probook kernel: wlan0: RX AssocResp from 
f0:d0:18:4a:6d:d1 (capab=0x1011 status=0 aid=33)
Nov 04 14:16:07 probook kernel: wlan0: associated
Nov 04 14:16:07 probook kernel: wlan0: Limiting TX power to 23 (23 - 0) 
dBm as advertised by f0:d0:18:4a:6d:d1
Nov 04 14:16:08 probook iwd[1078]: TLS: Tunnel has disconnected with 
alert: bad_certificate
Nov 04 14:16:09 probook iwd[1078]: EAP completed with eapFail
Nov 04 14:16:09 probook iwd[1078]: 4-Way handshake failed for ifindex: 
3, reason: 23
Nov 04 14:16:09 probook kernel: wlan0: deauthenticating from 
f0:d0:18:4a:6d:d1 by local choice (Reason: 23=IEEE8021X_FAILED)
Nov 04 14:16:09 probook iwd[1078]: event: connect-failed, reason: 23
Nov 04 14:16:09 probook iwd[1078]: event: state, old: connecting, new: 
disconnected
Nov 04 14:16:09 probook iwd[1078]: event: state, old: disconnected, new: 
autoconnect_quick
Nov 04 14:16:09 probook NetworkManager[789]: <error> [1793801769.1851] 
device (wlan0): Activation: (wifi) Network.Connect failed: 
GDBus.Error:net.connman.iwd.Failed: Operation failed
Nov 04 14:16:09 probook NetworkManager[789]: <warn> [1793801769.1858] 
device (wlan0): Activation: failed for connection 'eduroam'
```
My fp6 has also started getting its certs rejected at the same time and
I had to forget them and reprovision using our byod app - marvis client.
However, I can also see that my institution has changed their radius
server - it used to be `eduradius.reading.ac.uk` but it is now
`auth.mist.com`
While the server mask it not actually necessary to be saved in the
network config, I suspect that my institution has revoked all
certificates in the process of changing radius server, and yours may
have done the same.

Looking at the network using wifiman from my phone, I think they have
recently enabled wifi 7 and have started broadcasting on 6ghz? I do not
remember seeing broadcasts on 6g. Of note, using 6ghz enforces wpa3 and
using pmf. This is disabled in my networkmanager configuration, using
`pmf=1`.
The networkmanager docs suggest that, to use wpa3 only, key-mgmt must be
set to wpa-eap-suite-b-192. This errors until pmf is set to default or
required - makes sense, wpa3 enforces pmf. so set pmf=3 (required).

the corresponding journal log is a bit odd - the existing eduroam iwd
profile gets deleted. I cannot reliably replicate this. It appears that
editing the key.mgmt or pmf in the nmconnection may cause network
manager to delete the iwd profile - and then complain that an iwd
provisioning file must be provided...
```

Nov 04 14:31:41 probook NetworkManager[789]: <warn>  [1793802701.5954] 
keyfile: load: 
"/etc/NetworkManager/system-connections/eduroam.nmconnection": failed to 
load connection: invalid connection: 802-11-wireless-security.pmf: pmf 
can only be 'default' or 'required' when using 'owe', 'sae' or 
'wpa-eap-suite-b-192' key management
Nov 04 14:31:41 probook iwd[1078]: Error loading /var/lib/iwd//eduroam.8021x
```
I have booted a fedora live image and used our BYOD marvisclient-linux
provisioning app and successfully connected from there - thought it
still generates the exact same networkmanager configuration as
previously - identical to the one i have been using - including pmf=1
and key-mgmt=wpa-eap. Copying the certificates over to nixos and reusing
them with my existing config has not worked.

Is your institution also using HPE Mist by any chance?

All in all, I suspect this is a configuration change by the institution
which has introduced some sort of regression on iwd systems - looks like
i will be using usb tethering with my phone once again >:(

Regards, Jade

  2 November 2026 16:44:12 UTC, "Roxanne (Ruochong) Huang"
***@***.***> wrote:

    Thanks for the reply, Jade! I waited a few days for the new 7.3.1 to
    land in nixos-unstable and it's still affects my setup with iwd.
    Between my config which has and doesn't have the problem, the kernel
    (and initrd) was the only variable changed (according to nix-diff),
    so that part wasn't causing the issue. :(    But... I tested
    wpa_supplicant, and it totally works on 7.3.1, just as well as
    7.2.14    :), which makes it seem like iwd is the culprit of my
    problems. I should have considered this much earlier. I'd look more
    into what's going on with iwd in this scenario if the issue persists
    until I have more time. It's a bit worrying that there doesn't seem
    to have been any new commits to iwd since its last release in March,
    in spite of the livelihood in its mailing list and its past commit
    frequency. Best, Roxanne On 30/10/2026 18.46, Jade Wilk wrote:

        Hi, I am on 7.3.0 on my laptop with a qc wcn7850 (using
        ath12k_wifi7_pci) and it is working fine on rev
        3ec636362e1816bc2f0888fa0fa2c69f1bc9e504 (oct 23, yours seems to
        be oct 27) From my understanding, 4 way handshake failed is a
        regular auth failure? due to incorrect wpa passphrase/bad
        certificate? Perhaps there is a linux-firmare update between
        then? They tend to break wifi somewhat often... - Jade On
        30/10/2026 17:00, Roxanne Huang wrote:

            Dear Jade Wilk and Dear Walter McKelvie, sorry for writing
            out of nowhere. Since you were replying to the iwd EAP issue
            on Nixpkgs, I wonder if you've been experiencing an issue
            with EAP authentication on kernel 7.3.0. Since I updated to
            7.3.0, connecting to eduroam consistently ends up with
            "4-way handshake failed". Downgrading only the kernel to
            7.2.13 relieves the issue. I've experienced this on revision
            31ecbaca1bdefa45dffc409f0250bd8039ea0010 of nixpkgs, on two
            machines with different WiFi chips and different drivers.
            Now 7.3.1 and 7.2.14 just dropped, and I don't know if they
            fix the issue. Saying that I'm under-experienced with
            software and kernel development is an understatement, so I
            have barely any hope that I'd be able to read the diffs from
            7.2 to 7.3 to find out what the exact problem is. P.S.
            Thanks, Jade, for the example on the wiki. I've been really
            busy with university and forgot about it. I'd like to add
            that one can just embed all the relevant certificates and
            keys in the IWD provisioning file, which is what the script
            of my previous university did (albeit EAP-PEAP, enot
            EAP-TLS). Here's an example of what it'd look like.

                https://github.com/nacno-toporiame/miscellany/blob/main/easyroam_iwd/eduroam.8021x.example
                <

            Note that OpenSSL exports the PEM files with extra metadata
            outside of ---BEGIN xx-- and ---END xx---. If you embed
            them, that will result in an error, although if they're
            provided by an external PEM file, they're ignored without
            raising an issue. Best, Roxanne Huang
