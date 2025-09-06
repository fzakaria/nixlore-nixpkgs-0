From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] phpExtensions.gnupg: 1.5.1 -> 1.5.4
Date: Sat, 06 Sep 2025 11:01:54 +0000
Message-ID: <440364.r3192243383@nixpkgs.nixlore.dev>
In-Reply-To: <440364@nixpkgs.nixlore.dev>
References: <440364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440364#pullrequestreview-3192243383
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few of the tests fail for me on this branch:

```
PASS init object with custom home_dir [tests/gnupg_oo_init_home_dir.phpt] 
BORK Done [tests/gnupg_oo_keyinfo.phpt] reason: invalid output from CLEAN
PASS list signatures [tests/gnupg_oo_listsignatures.phpt] 
PASS sign a text with sigmode SIG_MODE_CLEAR [tests/gnupg_oo_sign_clear.phpt] 
PASS sign a text with mode SIG_MODE_DETACH [tests/gnupg_oo_sign_detach.phpt] 
PASS sign a text with mode SIG_MODE_DETACH and without armored output [tests/gnupg_oo_sign_detach_nonarmor.phpt] 
PASS sign a text with mode SIG_MODE_NORMAL [tests/gnupg_oo_sign_normal.phpt] 
BORK array(1) {_sign_normal_noarmor.phpt]
  [0]=>
  array(5) {
    ["fingerprint"]=>
    string(40) "2DF0DD02DC9B70B7F64F572E669E775E0A6284B3"
    ["validity"]=>
    int(0)
    ["timestamp"]=>
    int(1757156444)
    ["status"]=>
    int(0)
    ["summary"]=>
    int(0)
  }
}
string(7) "foo bar" [tests/gnupg_oo_sign_normal_noarmor.phpt] reason: invalid output from CLEAN
PASS delete a key from the keyring [tests/gnupg_res_deletekey.phpt] 
PASS encrypt and decrypt a text [tests/gnupg_res_encrypt.phpt] 
PASS encryptsign and decryptverify a text [tests/gnupg_res_encryptsign.phpt] 
BORK string(1672) "-----BEGIN PGP PUBLIC KEY BLOCK-----

mQENBF11JawBCAC6bWTtKtAj1dBih/UHR9iH1iADEmZde52aKyd7EXKtjs4Q2aXJ
kbn9R+kcJNx+AlnTSePQBkNz5brmEAQgk93rOsHaPUEROkfBR2C6AkjaJNnk0E43
pbUy6bWhmGR4kmpbvRnR/7kxVyplb5zSFAcio1I8RQ3ql0HkF//zLUouYzrMJn6e
GvffHw1revlSxo0leCcOsNE7AHGVgMxvUWYO0JT4Fs+JcpsTxG8MFE6I6SLZoY5W
XmtOsO0vMNJoTaXdqfJoLTkviPkRUZuF0DtzuT1oQLUTTaKvWxx2+33YF5HYrlNy
eepLFLh5mZ1/2HFWoQo2X1gFfb1R9EJPbFtJABEBAAG0GVBIUCBHbnVQRyA8Z251
cGdAcGhwLm5ldD6JATgEEwECACIFAl11JawCGwMGCwkIBwMCBhUIAgkKCwQWAgMB
Ah4BAheAAAoJEGaed14KYoSzo2QH/AxR9nAqevgbp2GHw+xw4R8XVHMeL2atROFU
ndldeYmtVNGh8ck/YSxMz/FY2qLbN3421xOi/ct7nVl77MLZxgZAnsD5qnm0doJl
Su/URzUmyhinKLmB9AdklGJNXrL0/dWF0t46Dmv+4W+Qnx3mNhZBUbSW5Ut2pXq0
d4XPTHfkQWgaTPblw97ncQzwVmDSLRqoJEl3yo3OW8/uE1a/ldivuMux5IEcA03l
5L/5g2QOe9cRxk+x9JCXBPqjJ9OIVMUUReGBVSfscGAhnD0bW/aNf5//eGkU9Gai
CCSdnIKCopRJSIZcv3OF+P+vh3gmGXAByyQKRvwpBdvosIsiEXi5AQ0EXXUlrAEI
AO43Q3D/VgdGGpHa4P0ppv6gY5jBnPHvpyd3Opu497H0z6Xe8rZfRxSpyOViPjF4
NIe2OX6tEAK/hYkH0o91BwbMGAwiljKomL45G4vPb0ve86d/MGrtdeDRt8WhlDEB
VfKpxi1bFtq7KvHvnv51iATndM1wE2v79vssMdmJEPRipo+GHiPoThEoO2bdtwI1
thHpUsdXPGpeMcM3F9FmdYpdsFsoyzZ6if7cbijhO4OArGNUm3oJTu66Vok9GjSa
V7HsLHJMNf/6Lc66FQSG8+kUKZ/R7s8NY+fS2oFONba3DT5qzA80rfiAFheeAFUz
HE3NLkkdPsnzNBOOtRot3bUAEQEAAYkBHwQYAQIACQUCXXUlrAIbDAAKCRBmnnde
CmKEs3t+B/4vUc2oXZXuEzIfL7Atv20VJomQCHrsbnNHErqCDJ+TpH6yjcKGGBNR
zlOOUpZWFN1Ii2Wml+XIIzOXiOhhH/A6iTTAVl72RQWwiRjm8kYYWThT4msPd5yX
QulbZRMxorIIrzs0tjIc5z5FXhSQhIaRjMSKqwJ/VGS9KEWut1F5akJNv/3klMW6
UTIxnj0IMlnL+GaPBf+f1+3Pxoli37aeISxzvLhtquLXc++ls9ICwF6CN9D+Vtp+
H2JaNPDtdHUzVBv0xQ1E3B1XeCiOIDFwWPWvCCY1FbgKXNrn5fdgsk69dLtTGJ4A
WU7na8AWygvMcdtuGjpNE4g24ln7Rrce
=sQ2w
-----END PGP PUBLIC KEY BLOCK-----
" [tests/gnupg_res_export.phpt] reason: invalid output from CLEAN
PASS get engineinfo [tests/gnupg_res_getengineinfo.phpt] 
PASS get error [tests/gnupg_res_geterror.phpt] 
BORK array(4) {s_geterrorinfo.phpt]
  ["generic_message"]=>
  bool(false)
  ["gpgme_code"]=>
  int(0)
  ["gpgme_source"]=>
  string(18) "Unspecified source"
  ["gpgme_message"]=>
  string(7) "Success"
} [tests/gnupg_res_geterrorinfo.phpt] reason: invalid output from CLEAN
PASS import a new key into the keyring [tests/gnupg_res_import.phpt] 
PASS init resource with custom file_name [tests/gnupg_res_init_file_name.phpt] 
PASS init resource with custom home_dir [tests/gnupg_res_init_home_dir.phpt] 
PASS get keyinfo [tests/gnupg_res_keyinfo.phpt] 
PASS list signatures [tests/gnupg_res_listsignatures.phpt] 
PASS sign a text with sigmode SIG_MODE_CLEAR [tests/gnupg_res_sign_clear.phpt] 
PASS sign a text with mode SIG_MODE_DETACH [tests/gnupg_res_sign_detach.phpt] 
PASS sign a text with mode SIG_MODE_DETACH and without armored output [tests/gnupg_res_sign_detach_nonarmor.phpt] 
PASS sign a text with mode SIG_MODE_NORMAL [tests/gnupg_res_sign_normal.phpt] 
PASS sign a text with mode SIG_MODE_NORMAL and without armored output [tests/gnupg_res_sign_normal_noarmor.phpt] 
=====================================================================
TIME END 2025-09-06 11:00:48

=====================================================================
TEST RESULT SUMMARY
---------------------------------------------------------------------
Exts skipped    :     0
Exts tested     :    12
---------------------------------------------------------------------

Number of tests :    37                33
Tests borked    :     4 ( 10.8%) --------
Tests skipped   :     0 (  0.0%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     0 (  0.0%) (  0.0%)
Tests passed    :    33 ( 89.2%) (100.0%)
---------------------------------------------------------------------
Time taken      : 9.542 seconds
=====================================================================

=====================================================================
BORKED TEST SUMMARY
---------------------------------------------------------------------
```
