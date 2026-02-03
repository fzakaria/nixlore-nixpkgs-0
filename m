From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 144.0.7559.109 -> 144.0.7559.132 (linux)
Date: Tue, 03 Feb 2026 22:27:33 +0000
Message-ID: <486708.c3844051150@nixpkgs.nixlore.dev>
In-Reply-To: <486708@nixpkgs.nixlore.dev>
References: <486708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486708#issuecomment-3844051150
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something with the updater, but I can't get more specific. Sending the following POST request to `https://tools.google.com/service/update2` produces the... interesting... response that 144.0.7559.97 is actually current (but removing targetversionprefix results in no update being offered!).

The protocol details are at https://github.com/google/omaha/blob/main/doc/ServerProtocolV3.md.

Request:
```
<?xml version="1.0" encoding="UTF-8"?>
<request
    protocol="3.0"
    version="KeystoneAdmin-0"
    ismachine="1"
    requestid="{{guid1}}"
    dedup="cr"
    sessionid="{{guid2}}"
    installsource="ondemandcheckforupdate"
    dlpref="cacheable"
    testsource="ossdev"
>
    <os platform="mac" version="13.1" arch="arm64e" sp="13.1.0_arm64e"></os>
    <app
        appid="com.google.Chrome"
        ap="universal"
        brand="GGRO"
        ismachine="1"
        rollback_allowed="true"
        sameversionupdate="true"
        targetversionprefix="144.0.7559"
        version="144.0.7559.61"
        installsource="ondemandcheckforupdate"
    >
        <updatecheck />
    </app>
</request>
```
Response:
```<?xml version="1.0" encoding="UTF-8"?>
<response protocol="3.0" server="prod">
    <daystart elapsed_days="6973" elapsed_seconds="51865"/>
    <app appid="com.google.Chrome" cohort="1:1y5/23r:" cohortname="Stable Installs &amp; Version Pins" status="ok">
        <updatecheck status="ok">
            <urls>
                <url codebase="http://edgedl.me.gvt1.com/edgedl/release2/chrome/acs3ozv33k7hgpukzi2nuehve3aa_144.0.7559.97/"/>
                <url codebase="http://dl.google.com/release2/chrome/acs3ozv33k7hgpukzi2nuehve3aa_144.0.7559.97/"/>
                <url codebase="http://www.google.com/dl/release2/chrome/acs3ozv33k7hgpukzi2nuehve3aa_144.0.7559.97/"/>
                <url codebase="https://edgedl.me.gvt1.com/edgedl/release2/chrome/acs3ozv33k7hgpukzi2nuehve3aa_144.0.7559.97/"/>
                <url codebase="https://dl.google.com/release2/chrome/acs3ozv33k7hgpukzi2nuehve3aa_144.0.7559.97/"/>
                <url codebase="https://www.google.com/dl/release2/chrome/acs3ozv33k7hgpukzi2nuehve3aa_144.0.7559.97/"/>
            </urls>
            <manifest version="144.0.7559.97">
                <actions>
                    <action event="update" run="GoogleChrome-144.0.7559.97.dmg"/>
                    <action DisplayVersion="144.0.7559.97" event="postinstall"/>
                </actions>
                <packages>
                    <package fp="1.ba1356bc09e27f16cd30f47d4225d28290caf6d9e29b7f6ad9b2cc08cf50f77c" hash="C0J0z+tdyomebsCTpPvBbBFp0Bs=" hash_sha256="ba1356bc09e27f16cd30f47d4225d28290caf6d9e29b7f6ad9b2cc08cf50f77c" name="GoogleChrome-144.0.7559.97.dmg" required="true" size="237740786"/>
                </packages>
            </manifest>
        </updatecheck>
    </app>
</response>
```
