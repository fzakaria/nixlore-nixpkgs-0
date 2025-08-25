From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.2.2 -> 18.3.1
Date: Mon, 25 Aug 2025 13:11:05 +0000
Message-ID: <436772.c3220215442@nixpkgs.nixlore.dev>
In-Reply-To: <436772@nixpkgs.nixlore.dev>
References: <436772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436772#issuecomment-3220215442
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test currently fails with
```
error: builder for '/nix/store/djfkyhcmvgs5mldjc4y20cjzl3x0m7il-vm-test-run-gitlab.drv' failed with exit code 1;                  
       last 25 log lines:                                                                                                         
       > gitlab # [    6.946437] gitaly[1284]: time="2025-08-25T11:17:12.244Z" level=info msg="maxprocs: Leaving GOMAXPROCS=4: CPU
 quota undefined" pid=1284                                                                                                        
       > gitlab # [    6.947836] gitaly[1284]: time="2025-08-25T11:17:12.244Z" level=info msg="grpc prometheus histograms enabled"
 latencies="[0.001 0.005 0.025 0.1 0.5 1 10 30 60 300 1500]" pid=1284                                                             
       > gitlab # [    6.951409] gitaly[1284]: time="2025-08-25T11:17:12.245Z" level=info msg="Starting Gitaly" pid=1284 version= 
       > gitlab # [    6.958858] gitaly[1284]: time="2025-08-25T11:17:12.259Z" level=info msg="finished initializing cgroups" dura
tion_ms=0 pid=1284                                                                                                                
       > gitlab # [    7.111411] gitaly[1284]: time="2025-08-25T11:17:12.411Z" level=info msg="finished unpacking auxiliary binari
es" duration_ms=152 pid=1284                                                                                                      
       > gitlab # [    7.114932] gitaly[1284]: time="2025-08-25T11:17:12.415Z" level=info msg="finished initializing bootstrap" du
ration_ms=0 pid=1284                                                                                                              
       > gitlab # [    7.138647] gitaly[1284]: unclean Gitaly shutdown: creating Git command factory: setting up Git execution env
ironment: constructing Git environment: checking bundled Git binary "gitaly-git-remote-http-v2.50": no such file or directory     
       > gitlab # [    7.153182] dhcpcd[969]: eth0: soliciting an IPv6 router                                                     
       > gitlab # [    7.155383] dhcpcd[969]: eth0: Router Advertisement from fe80::2                                             
       > gitlab # [    7.156518] dhcpcd[969]: eth0: adding address fec0::5054:ff:fe12:3456/64                                     
       > gitlab # [    7.157596] dhcpcd[969]: eth0: adding route to fec0::/64                                                     
       > gitlab # [    7.160388] dhcpcd[969]: eth0: adding default route via fe80::2                                              
       > gitlab # [    7.166262] systemd[1]: gitaly.service: Main process exited, code=exited, status=1/FAILURE                   
       > gitlab # [    7.169563] systemd[1]: gitaly.service: Failed with result 'exit-code'.                                      
       > gitlab # [    7.173815] systemd[1]: gitaly.service: Consumed 761ms CPU time, 330.2M memory peak, 142.7M read from disk.  
       > !!! Traceback (most recent call last):                                                                                   
       > !!!   File "<string>", line 2, in <module>                                                                               
       > !!!     gitlab.wait_for_unit("gitaly.service")                                                                           
       > !!!                                                                                                                      
       > !!! RequestedAssertionFailed: unit "gitaly.service" reached state "failed"                                               
       > cleanup                                                                                                                  
       > kill machine (pid 11)                                                                                                    
       > qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/p
ython3.13)                                                                                                                        
       > kill vlan (pid 9)                                                                                                        
       > (finished: cleanup, in 0.01 seconds)                                                                                     
       For full logs, run:                                                                                                        
         nix log /nix/store/djfkyhcmvgs5mldjc4y20cjzl3x0m7il-vm-test-run-gitlab.drv 
```
I have yet to find out how to fix that.
