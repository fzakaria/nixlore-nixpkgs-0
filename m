From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexiv2: init at 2.16.0
Date: Sun, 27 Sep 2026 14:45:25 +0000
Message-ID: <546026.c5856859910@nixpkgs.nixlore.dev>
In-Reply-To: <546026@nixpkgs.nixlore.dev>
References: <546026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546026#issuecomment-5856859910
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, 3 of the tests are failing for me now.
```
python3.14-pyexiv> text1 = '<?xpacket begin="\ufeff" id="W5M0MpCehiHzreSzNTczkc9d"?> <x:xmpmeta xmlns:x="adobe:ns:meta/" x:xmptk="XMP Core 4.4.0-...                                                                                                   <?xpacket end="w"?>'                            
python3.14-pyexiv> text2 = '<?xpacket begin="\ufeff" id="W5M0MpCehiHzreSzNTczkc9d"?> <x:xmpmeta xmlns:x="adobe:ns:meta/" x:xmptk="XMP Core 4.4.0-...                                                                                                   <?xpacket end="w"?>'                            
python3.14-pyexiv>                                                                                                                                                                                                                                                                                     
python3.14-pyexiv>     def diff_text(text1: (str, bytes), text2: (str, bytes)):                                                                                                                                                                                                                        
python3.14-pyexiv>         max_len = max(len(text1), len(text2))                                                                                                                                                                                                                                       
python3.14-pyexiv>         for i in range(max_len):                                     
python3.14-pyexiv> >           assert text1[i:i+1] == text2[i:i+1], "The two text is different at index {} :\n{}\n{}".format(i, text1[i:i+10], text2[i:i+10])
python3.14-pyexiv>                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                     
python3.14-pyexiv> E           AssertionError: The two text is different at index 268 :                
python3.14-pyexiv> E           p="http://                                             
python3.14-pyexiv> E           l="http://                                                                           
python3.14-pyexiv>                                          
python3.14-pyexiv> pyexiv2/tests/base.py:42: AssertionError                              
python3.14-pyexiv> =========================== short test summary info ============================
python3.14-pyexiv> FAILED pyexiv2/tests/test_func.py::test_read_raw_xmp - AssertionError: The two text is different at index 268 :
python3.14-pyexiv> FAILED pyexiv2/tests/test_func.py::test_modify_raw_xmp - AssertionError: The two text is different at index 268 :                                                                                                                                                                   
python3.14-pyexiv> FAILED pyexiv2/tests/test_perf.py::test_memory_leak_when_reading - AssertionError: The two text is different at index 268 :
python3.14-pyexiv> ================= 3 failed, 46 passed, 1 deselected in 29.59s ==================
```
