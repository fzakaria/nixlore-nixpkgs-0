From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysnmplib: 5.0.24 -> 6.0.0
Date: Wed, 18 Nov 2026 14:20:23 +0000
Message-ID: <589930.c6981272754@nixpkgs.nixlore.dev>
In-Reply-To: <589930@nixpkgs.nixlore.dev>
References: <589930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589930#issuecomment-6981272754
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The used test snippet:
```
#!/usr/bin/env python3
from pysnmp.hlapi import *

iterator = get_cmd(SnmpEngine(),
                  #CommunityData('public', mpModel=0),  # SNMPv1
                  CommunityData('public', mpModel=1),  # SNMPv2c
                  UdpTransportTarget(('172.16.10.254', 161)),
                  ContextData(),
                  ObjectType(ObjectIdentity('SNMPv2-MIB', 'sysDescr', 0)))

errorIndication, errorStatus, errorIndex, varBinds = next(iterator)

if errorIndication:  # SNMP engine errors
    print(errorIndication)
else:
    if errorStatus:  # SNMP agent errors
        print('%s at %s' % (errorStatus.prettyPrint(), varBinds[int(errorIndex)-1] if errorIndex else '?'))
    else:
        for varBind in varBinds:  # SNMP response contents
            print(' = '.join([x.prettyPrint() for x in varBind]))
```
