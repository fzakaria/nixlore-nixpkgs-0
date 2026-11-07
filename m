From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Sat, 07 Nov 2026 18:19:26 +0000
Message-ID: <583203.c6711236630@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6711236630
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using ell to verify fails but openssl thinks it is fine ([this example](https://bbs.archlinux.org/viewtopic.php?pid=2170213#p2170213)) (super simple [nix-shell](https://gist.github.com/jadewilk/c0e1584012ce7f1ea2dd79440c1877fc))

does this mean my institution has a bad certificate? I dont actually understand what untrusted means in the chain shown by `openssl verify`
```
[nix-shell:/share]$ ./certchain-verify ca-certificate.pem iwd-tls-debug-server-cert.pem
Verification failed: Linking certificate 2 / 2 failed, 1 / 2 matched a trusted certificate, root not verified

[nix-shell:/share]$ openssl verify -show_chain -CAfile ~/.config/marvisclient/certs/ca-certificate.pem iwd-tls-debug-server-cert.pem
iwd-tls-debug-server-cert.pem: OK
Chain:
depth=0: C=US, O=Mist, OU=ea9c5bae-fc28-4d81-abe1-abb0014b69d8, CN=auth.mist.com (untrusted)
depth=1: C=US, O=Mist, OU=OrgCA, CN=ea9c5bae-fc28-4d81-abe1-abb0014b69d8

[nix-shell:/share]$ openssl verify  -CAfile ~/.config/marvisclient/certs/ca-certificate.pem iwd-tls-debug-server-cert.pem
iwd-tls-debug-server-cert.pem: OK
```
 cert
```
Certificate:
    Data:
        Version: 3 (0x2)
        Serial Number: 1 (0x1)
        Signature Algorithm: sha256WithRSAEncryption
        Issuer: C=US, O=Mist, OU=OrgCA, CN=ea9c5bae-fc28-4d81-abe1-abb0014b69d8
        Validity
            Not Before: Mar 10 20:21:14 2021 GMT
            Not After : Mar  8 20:21:14 2031 GMT
        Subject: C=US, O=Mist, OU=OrgCA, CN=ea9c5bae-fc28-4d81-abe1-abb0014b69d8
        Subject Public Key Info:
            Public Key Algorithm: rsaEncryption
                Public-Key: (4096 bit)
                Modulus:
                    00:cc:76:85:9b:fa:0a:3e:f6:b3:a2:4f:60:d6:88:
                    96:a5:70:bd:0f:b7:1b:9c:86:19:f5:5e:6d:d9:26:
                    e3:53:33:76:b8:0a:53:8a:35:9c:2a:15:56:79:5f:
                    29:e1:85:8c:4c:1e:be:5c:ac:f6:ea:aa:10:7f:75:
                    99:dd:9b:29:cf:04:02:1d:bf:5a:4d:25:20:84:58:
                    bd:4a:48:84:37:2b:4f:8d:fd:57:33:d0:aa:9b:0f:
                    71:27:f4:dd:86:a9:4b:ec:af:e9:d3:63:82:f6:5a:
                    54:b9:f6:99:b3:fc:f9:fa:ae:7d:09:86:09:63:7e:
                    fd:41:fe:ac:34:cb:cd:61:f0:6d:3b:81:d8:97:e9:
                    fc:88:71:50:dc:28:22:83:49:2e:41:cd:b7:3d:f9:
                    f6:be:25:59:10:9a:7c:6f:4d:7e:51:16:a4:b8:8a:
                    6a:8d:30:45:f8:0d:72:72:f6:d8:92:2e:02:72:02:
                    c2:dd:96:41:46:e7:5c:94:ac:1e:7c:98:3d:19:be:
                    1d:21:24:40:3c:34:24:81:e8:09:e4:05:99:84:6e:
                    20:b9:ca:8f:08:b9:ec:87:3f:40:2b:df:b5:8a:8a:
                    2c:53:ff:3e:82:42:08:1b:5e:2e:a8:9e:01:4e:6e:
                    c1:f0:0e:0b:63:49:fb:96:1f:5d:b4:3f:94:40:64:
                    4a:b7:fc:4b:3b:e2:d8:79:99:60:9a:2e:55:95:5e:
                    03:7b:41:4b:30:f8:93:4e:ae:39:9c:10:36:ac:ae:
                    e0:60:ac:24:db:18:e6:d2:50:78:34:d4:6c:15:6b:
                    a7:e9:c1:de:9c:40:87:1e:79:a6:89:24:2c:bd:18:
                    11:56:4f:76:45:29:90:2c:1b:50:24:b4:cc:9d:b9:
                    e4:7f:bb:af:09:44:77:34:d2:57:48:7c:d9:74:21:
                    72:6c:01:2e:8f:fd:76:0c:cb:b2:3b:c6:b7:9c:f4:
                    6a:4f:25:00:ee:9f:e2:7a:dc:5f:d9:f3:5d:ac:ad:
                    fd:4c:2f:bc:0f:f7:07:9f:1f:44:03:7f:63:94:58:
                    0b:ad:0a:ce:a4:3d:58:50:a9:65:73:0e:18:80:ef:
                    58:59:c3:23:55:ca:6f:77:ef:e0:78:f3:cc:f5:81:
                    53:a7:0f:13:c9:26:4e:a6:ea:22:c5:8e:8b:ed:de:
                    cb:14:f6:94:89:aa:e8:de:43:f3:6a:6b:98:c1:a6:
                    bc:ee:c0:bf:4f:53:dc:b7:f4:33:8e:4b:16:87:a9:
                    07:49:68:0b:18:2e:a8:69:e0:db:84:c3:d3:e9:da:
                    63:fd:ab:36:d6:e0:be:64:21:f5:f8:17:3b:17:e7:
                    96:be:b1:a7:d9:23:8f:38:3e:55:76:51:26:d5:7e:
                    8d:b5:e3
                Exponent: 65537 (0x10001)
        X509v3 extensions:
            X509v3 Subject Alternative Name: 
                DNS:ea9c5bae-fc28-4d81-abe1-abb0014b69d8
            X509v3 Basic Constraints: critical
                CA:TRUE
            X509v3 CRL Distribution Points: 
                Full Name:
                  URI:http://api.eu.mist.com/api/v1/orgs/ea9c5bae-fc28-4d81-abe1-abb0014b69d8/crl

    Signature Algorithm: sha256WithRSAEncryption
    Signature Value:
        76:82:f2:7d:35:08:27:a2:09:57:34:5c:cd:71:96:26:cc:de:
        fc:ba:7c:66:10:3f:d2:5e:c4:19:8e:ec:b9:1e:a5:2a:73:e6:
        44:5e:ce:51:bc:89:87:7a:6f:ee:70:fc:b6:45:7e:1f:ce:14:
        30:5e:76:fb:55:93:e6:3e:fa:f1:f7:4c:89:86:1c:f5:5a:20:
        5d:93:1f:fb:9c:0d:dc:bd:09:2b:d4:7d:c3:ca:dd:79:2c:14:
        19:04:2a:b6:70:cd:48:01:33:63:76:33:72:2b:7b:62:5d:44:
        15:29:14:e1:39:1d:67:bd:9d:13:7a:34:63:62:01:35:cd:64:
        55:1a:51:ac:0c:28:a4:61:44:51:89:b5:cd:a3:8b:d2:49:d4:
        63:12:c5:af:da:82:c1:ab:94:8f:01:7d:b4:a0:72:fd:7e:0c:
        c6:67:89:c4:45:b0:6c:44:5b:68:6b:ed:ff:48:d6:44:32:da:
        ed:19:3e:33:53:d9:2d:28:bb:f8:85:b2:4b:6b:10:a5:0b:4a:
        dd:34:5c:da:aa:8f:0d:b4:63:35:2b:ac:ca:4e:a9:89:d5:2e:
        97:61:90:9d:68:c0:21:22:1d:5d:de:ac:f4:d0:cc:fa:79:59:
        5e:47:78:dc:bc:43:36:41:6a:d4:9a:91:d8:95:6a:2d:8b:1b:
        c4:cf:6d:3c:d2:f4:5f:ff:f6:f3:63:2f:77:c5:3c:c0:49:16:
        88:a3:a0:28:f9:3b:4f:c9:c1:3c:10:5b:3d:21:2c:c0:31:83:
        07:cb:ca:a4:e3:ce:01:00:8e:3e:73:c2:de:11:4d:38:50:35:
        82:4c:05:e8:7f:b9:c7:26:cf:ce:9a:03:91:4a:d4:cf:08:60:
        9a:31:10:f6:02:f6:8a:16:15:de:3b:68:72:e5:20:52:d5:40:
        44:da:e3:48:e3:07:ab:8a:c2:f2:39:0f:08:c5:5b:90:22:6a:
        60:8d:79:fc:18:05:df:e4:0a:9d:3b:ac:a0:6e:5e:da:05:a2:
        2c:a9:3e:8a:39:a2:cb:aa:e3:65:ec:94:d5:6e:40:85:4c:6a:
        f0:31:51:b4:fe:51:4d:6a:c3:5b:c4:7c:e8:16:0f:85:9c:8c:
        a8:a9:2b:cc:2f:98:a5:a5:16:57:8d:86:48:7b:a5:98:52:d5:
        d8:e4:55:7c:64:25:56:e4:b3:1e:d7:20:7d:c8:01:80:86:2b:
        e3:e1:c6:be:08:3b:06:70:c1:6a:36:96:18:2b:f2:8f:85:48:
        d0:68:4b:f4:f1:42:46:6e:46:9c:f9:78:8a:af:1a:45:7b:e0:
        6c:dc:b6:77:3e:2f:03:14:42:c9:59:2a:2b:6b:29:38:5b:74:
        7d:44:b0:5f:9a:d7:ff:c2
```
