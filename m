From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysnmplib: disable on python >=3.12
Date: Fri, 20 Feb 2026 21:44:50 +0000
Message-ID: <492283.c3937300392@nixpkgs.nixlore.dev>
In-Reply-To: <492283@nixpkgs.nixlore.dev>
References: <492283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492283#issuecomment-3937300392
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During runtime, not build.

Below, you can find some lines from my console (manually reduced quite some text).
At the bottom you see the content of my test script (test_pysnmplib.py), it consists of a shebang and the simplest example I found on pysnmp's howto, which I could copy from their website.
With python312 and python313 there are errors about some missing magic, but with python311 everything is fine and I can use this SNMP library.
````
c0-python3.11-pysnmplib-5.0.24-dist
checking for references to /build/ in /nix/store/wid8nd3wpamr0m6j4a6df8n16jqr9bc0-python3.11-pysnmplib-5.0.24-dist...
patching script interpreter paths in /nix/store/wid8nd3wpamr0m6j4a6df8n16jqr9bc0-python3.11-pysnmplib-5.0.24-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pysnmp

$ ./test_pysnmplib.py 
No SNMP response received before timeout

$ exit
exit

$ nix-shell -p python313Packages.pysnmplib

$ ./test_pysnmplib.py 
Traceback (most recent call last):
  File "/nix/store/kyp7lmdjrb8w19vhgcilhxj9d5xzzrgm-python3.13-pysnmplib-5.0.24/lib/python3.13/site-packages/pysnmp/smi/builder.py", line 18, in <module>
    PY_MAGIC_NUMBER = importlib.util.MAGIC_NUMBER
                      ^^^^^^^^^^^^^^
AttributeError: module 'importlib' has no attribute 'util'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/kyp7lmdjrb8w19vhgcilhxj9d5xzzrgm-python3.13-pysnmplib-5.0.24/lib/python3.13/site-packages/pysnmp/smi/builder.py", line 23, in <module>
    raise ImportError()
ImportError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "~/test_pysnmplib.py", line 2, in <module>
    from pysnmp.hlapi import *
  File "/nix/store/kyp7lmdjrb8w19vhgcilhxj9d5xzzrgm-python3.13-pysnmplib-5.0.24/lib/python3.13/site-packages/pysnmp/hlapi/__init__.py", line 9, in <module>
    from pysnmp.smi.rfc1902 import *
  File "/nix/store/kyp7lmdjrb8w19vhgcilhxj9d5xzzrgm-python3.13-pysnmplib-5.0.24/lib/python3.13/site-packages/pysnmp/smi/rfc1902.py", line 10, in <module>
    from pysnmp.smi.builder import ZipMibSource
  File "/nix/store/kyp7lmdjrb8w19vhgcilhxj9d5xzzrgm-python3.13-pysnmplib-5.0.24/lib/python3.13/site-packages/pysnmp/smi/builder.py", line 26, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'

$ exit
exit

$ nix-shell -p python312Packages.pysnmplib

$ ./test_pysnmplib.py 
Traceback (most recent call last):
  File "/nix/store/54glmbclybf9xr6rdm5lsn9b2k5hsypl-python3.12-pysnmplib-5.0.24/lib/python3.12/site-packages/pysnmp/smi/builder.py", line 18, in <module>
    PY_MAGIC_NUMBER = importlib.util.MAGIC_NUMBER
                      ^^^^^^^^^^^^^^
AttributeError: module 'importlib' has no attribute 'util'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/54glmbclybf9xr6rdm5lsn9b2k5hsypl-python3.12-pysnmplib-5.0.24/lib/python3.12/site-packages/pysnmp/smi/builder.py", line 23, in <module>
    raise ImportError()
ImportError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "~/test_pysnmplib.py", line 2, in <module>
    from pysnmp.hlapi import *
  File "/nix/store/54glmbclybf9xr6rdm5lsn9b2k5hsypl-python3.12-pysnmplib-5.0.24/lib/python3.12/site-packages/pysnmp/hlapi/__init__.py", line 9, in <module>
    from pysnmp.smi.rfc1902 import *
  File "/nix/store/54glmbclybf9xr6rdm5lsn9b2k5hsypl-python3.12-pysnmplib-5.0.24/lib/python3.12/site-packages/pysnmp/smi/rfc1902.py", line 10, in <module>
    from pysnmp.smi.builder import ZipMibSource
  File "/nix/store/54glmbclybf9xr6rdm5lsn9b2k5hsypl-python3.12-pysnmplib-5.0.24/lib/python3.12/site-packages/pysnmp/smi/builder.py", line 26, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'

$ cat test_pysnmplib.py 
#!/usr/bin/env python3
from pysnmp.hlapi import *

iterator = getCmd(SnmpEngine(),
                  CommunityData('public'),
                  UdpTransportTarget(('demo.snmplabs.com', 161)),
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
